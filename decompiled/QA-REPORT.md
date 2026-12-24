# Automated decompilation and build QA

## Decompilation integrity

- JADX final error count: **101**
- Methods listed by JADX: **73** (see jadx-errors.md)
- Decompiled Java files: **3195**
- Decoded Smali files: **6284**
- APKTool decoded output: **PASS**
- Android manifest XML: **PASS**
- Application ID: 'com.ltdat.ytcar'
- minSdk / targetSdk: 'unknown' / 'unknown'

## Build checks

- APKTool rebuild (Smali/resources): **NOT RUN**
- Gradle Android build (Java project): **NOT RUN**
- Gradle dependency declaration: **TODO / incomplete**

A successful decompilation does not guarantee that JADX reconstructed every method. A successful Gradle build and a successful APKTool rebuild are separate checks.
