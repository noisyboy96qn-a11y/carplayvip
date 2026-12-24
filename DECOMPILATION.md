# Decompile APK with GitHub Actions

This repository includes a manual GitHub Actions workflow that decompiles the APK with JADX and APKTool.

## Run it

1. Open the repository's **Actions** tab.
2. Select **Decompile APK**.
3. Select **Run workflow**.
4. Keep the APK path as `YoutubeCar-YouTube-No-Waze-fixed.apk`, unless the APK has been moved.
5. Start the workflow and open the run to monitor its logs.

## Output

The workflow writes the results to `decompiled/` on the selected branch:

- `decompiled/jadx/`: best-effort Java source and resources reconstructed by JADX.
- `decompiled/apktool/`: decoded manifest, resources and Smali output from APKTool.
- `decompiled/REPORT.md`: input APK SHA-256 and tool exit codes.
- `decompiled/*.log`: decompiler logs.

It also uploads the whole `decompiled/` directory as a downloadable Actions artifact (retained for 14 days).

## Permissions

The workflow requests `contents: write` so it can commit the generated output to the selected branch. In **Settings → Actions → General → Workflow permissions**, allow read and write permissions for the repository's `GITHUB_TOKEN`. Branch protection rules may also prevent direct pushes.

## Important limitations

Decompilation is not restoration of the original project. An APK does not contain the original comments, all source-level names, Gradle configuration, or complete project history. JADX may reconstruct Java-like code from DEX; APKTool provides Smali and decoded Android resources. The resulting output may need substantial manual work before it can be built as an Android Studio project.

Only decompile APKs that you own or are authorized to analyze. This workflow downloads the latest published JADX and APKTool release assets at run time.
