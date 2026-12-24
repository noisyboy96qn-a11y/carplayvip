# APK decompilation with GitHub Actions

The workflow runs automatically when the APK or its workflow definition changes on `main`. It can also be started manually from **Actions → Decompile APK → Run workflow**.

## Input

Default APK: `YoutubeCar-YouTube-No-Waze-fixed.apk`.

When starting the workflow manually, the `apk_path` input can point to another APK stored in this repository.

## Output

The workflow writes to `decompiled/`:

- `decompiled/jadx/`: JADX's reconstructed Java source, decoded resources, and an Android Gradle project export.
- `decompiled/apktool/`: decoded `AndroidManifest.xml`, resources, and Smali output.
- `decompiled/REPORT.md`: APK SHA-256, run date, and decompiler exit codes.
- `decompiled/*.log`: tool logs.

The same output is uploaded as a GitHub Actions artifact for 14 days and committed to the selected branch.

## Toolchain and integrity

- JADX 1.5.7
- APKTool 3.0.3
- Downloads are verified against pinned SHA-256 checksums before execution.
- Java 17 is used on the GitHub-hosted runner.

## Repository permissions

The workflow requests `contents: write` to commit its output. Check **Settings → Actions → General → Workflow permissions** and allow read/write repository permissions if the commit step is denied. Branch protection may also block direct pushes.

## Limitations

The Gradle project is generated from the APK's DEX and resources; it is not the original Android Studio project. Original comments, source formatting, original variable names (especially after obfuscation), project history, and some build configuration cannot be recovered from an APK. The exported project may need manual fixes before it builds successfully. JADX itself notes that it cannot decompile every APK instruction perfectly.

Only use this workflow for APKs you own or are authorized to analyze.
