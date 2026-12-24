#!/usr/bin/env python3
"""Create a deterministic QA report for JADX and APKTool output."""
from __future__ import annotations

import argparse
import os
import re
import xml.etree.ElementTree as ET
from pathlib import Path


def read_text(path: Path) -> str:
    try:
        return path.read_text(encoding="utf-8", errors="replace").replace("\r", "\n")
    except OSError:
        return ""


def result_label(value: str) -> str:
    value = (value or "not run").strip().lower()
    if value in {"success", "passed", "0"}:
        return "PASS"
    if value in {"failure", "failed", "1"}:
        return "FAIL"
    return "NOT RUN"


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", default="decompiled", help="Decompilation output directory")
    parser.add_argument("--output", default=None, help="QA report output path")
    parser.add_argument("--errors-output", default=None, help="JADX method error list output path")
    parser.add_argument("--apktool-build-log", default=None)
    parser.add_argument("--gradle-build-log", default=None)
    parser.add_argument("--apktool-build-status", default=os.getenv("APKTOOL_BUILD_OUTCOME", "not run"))
    parser.add_argument("--gradle-build-status", default=os.getenv("GRADLE_BUILD_OUTCOME", "not run"))
    args = parser.parse_args()

    root = Path(args.root)
    output = Path(args.output) if args.output else root / "QA-REPORT.md"
    errors_output = Path(args.errors_output) if args.errors_output else root / "jadx-errors.md"

    jadx_log = read_text(root / "jadx.log")
    jadx_lines = [line.strip() for line in jadx_log.splitlines() if line.strip()]
    failed_methods = []
    error_details = []
    error_categories = {}
    for line in jadx_lines:
        summary_item = re.search(r"ERROR\s+-\s+Method:\s*(.+)$", line)
        if summary_item:
            failed_methods.append(summary_item.group(1).strip())

        category = None
        detail_item = None
        pass_item = re.search(r"ERROR\s+-\s+(NullPointerException|JadxOverflowException|JadxRuntimeException) in pass:.*? in method:\s*(.*?), file:", line)
        codegen_item = re.search(r"ERROR\s+-\s+Method code generation error in method:\s*(.*?), file:", line)
        if pass_item:
            category = pass_item.group(1)
            detail_item = pass_item.group(2).strip()
        elif codegen_item:
            category = "Method code generation error"
            detail_item = codegen_item.group(1).strip()
        if category:
            error_categories[category] = error_categories.get(category, 0) + 1
            error_details.append((category, detail_item))

    failed_methods = list(dict.fromkeys(failed_methods))
    error_details = list(dict.fromkeys(error_details))
    summary_match = re.search(r"finished with errors,\s*count:\s*(\d+)", jadx_log, re.I)
    jadx_error_count = int(summary_match.group(1)) if summary_match else sum(error_categories.values())

    java_root = root / "jadx" / "app" / "src" / "main" / "java"
    java_count = sum(1 for _ in java_root.rglob("*.java")) if java_root.exists() else 0
    smali_count = sum(1 for p in (root / "apktool").glob("smali*/**/*.smali")) if (root / "apktool").exists() else 0

    manifest_path = root / "apktool" / "AndroidManifest.xml"
    manifest_valid = False
    package_name = "unknown"
    min_sdk = "unknown"
    target_sdk = "unknown"
    manifest_error = ""
    if manifest_path.exists():
        try:
            manifest = ET.parse(manifest_path).getroot()
            manifest_valid = manifest.tag == "manifest"
            package_name = manifest.attrib.get("package", "unknown")
            android_ns = "{http://schemas.android.com/apk/res/android}"
            uses_sdk = next((item for item in manifest if item.tag.rsplit("}", 1)[-1] == "uses-sdk"), None)
            if uses_sdk is not None:
                min_sdk = uses_sdk.attrib.get(android_ns + "minSdkVersion", "unknown")
                target_sdk = uses_sdk.attrib.get(android_ns + "targetSdkVersion", "unknown")
        except ET.ParseError as exc:
            manifest_error = str(exc)

    gradle_file = root / "jadx" / "app" / "build.gradle"
    gradle_text = read_text(gradle_file)
    missing_dependencies = bool(re.search(r"TODO:\s*dependencies", gradle_text)) or not gradle_text.strip()

    apktool_build = result_label(args.apktool_build_status)
    gradle_build = result_label(args.gradle_build_status)

    errors_output.parent.mkdir(parents=True, exist_ok=True)
    error_lines = [
        "# JADX reconstruction diagnostics",
        "",
        f"- JADX final error count: **{jadx_error_count}**",
        f"- Methods listed in JADX's final summary: **{len(failed_methods)}**",
        f"- Detailed method error records: **{len(error_details)} unique entries**",
        "",
        "## Error records by type",
        "",
    ]
    if error_categories:
        error_lines.extend(f"- {category}: **{count}**" for category, count in sorted(error_categories.items()))
    else:
        error_lines.append("- No detailed error records were parsed.")
    error_lines.extend(["", "## Methods from JADX's final summary", ""])
    if failed_methods:
        error_lines.extend(f"{index}. '{method}'" for index, method in enumerate(failed_methods, 1))
    else:
        error_lines.append("No failed methods were listed in the JADX log.")
    error_lines.extend(["", "## Methods with detailed pass errors", ""])
    if error_details:
        error_lines.extend(f"- **{category}** — '{method}'" for category, method in error_details)
    else:
        error_lines.append("No pass-level method errors were parsed.")
    errors_output.write_text("\n".join(error_lines) + "\n", encoding="utf-8")

    apktool_log_excerpt = read_text(Path(args.apktool_build_log)) if args.apktool_build_log else ""
    gradle_log_excerpt = read_text(Path(args.gradle_build_log)) if args.gradle_build_log else ""

    lines = [
        "# Automated decompilation and build QA",
        "",
        "## Decompilation integrity",
        "",
        f"- JADX final error count: **{jadx_error_count}**",
        f"- Error records by type: **{', '.join(f'{key}={value}' for key, value in sorted(error_categories.items())) or 'not available'}**",
        f"- Methods listed in JADX's final summary: **{len(failed_methods)}** (see jadx-errors.md)",
        f"- Decompiled Java files: **{java_count}**",
        f"- Decoded Smali files: **{smali_count}**",
        f"- APKTool decoded output: **{'PASS' if (root / 'apktool' / 'apktool.yml').exists() and smali_count > 0 else 'FAIL'}**",
        f"- Android manifest XML: **{'PASS' if manifest_valid else 'FAIL'}**",
        f"- Application ID: '{package_name}'",
        f"- minSdk / targetSdk: '{min_sdk}' / '{target_sdk}'",
        "",
        "## Build checks",
        "",
        f"- APKTool rebuild (Smali/resources): **{apktool_build}**",
        f"- Gradle Android build (Java project): **{gradle_build}**",
        f"- Gradle dependency declaration: **{'TODO / incomplete' if missing_dependencies else 'present'}**",
        "",
        "A successful decompilation does not guarantee that JADX reconstructed every method. A successful Gradle build and a successful APKTool rebuild are separate checks.",
    ]

    if manifest_error:
        lines.extend(["", "## Manifest parsing error", "", manifest_error])
    if apktool_log_excerpt and apktool_build == "FAIL":
        lines.extend(["", "## APKTool rebuild log (last lines)", "", "\n".join("> " + line for line in apktool_log_excerpt.splitlines()[-35:])])
    if gradle_log_excerpt and gradle_build == "FAIL":
        lines.extend(["", "## Gradle build log (last lines)", "", "\n".join("> " + line for line in gradle_log_excerpt.splitlines()[-45:])])

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
