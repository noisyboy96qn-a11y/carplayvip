# Automated decompilation and build QA

## Decompilation integrity

- JADX final error count: **101**
- Error records by type: **JadxOverflowException=49, JadxRuntimeException=19, Method code generation error=3, NullPointerException=30**
- Methods listed in JADX's final summary: **73** (see jadx-errors.md)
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
