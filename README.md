# JDK Installer & VS Code Setup

This workspace contains scripts and settings to install and configure the provided JDK zip and verify Java in VS Code.

Steps:

1. Open PowerShell as Administrator (recommended) or normal user for per-user install.

2. Run the installer (adjust `-ZipPath` if your zip is elsewhere):

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process -Force
cd 'C:\Users\Sahil\Downloads\JAVA DSA COURSE TUTORIAL'
.\install_jdk_and_configure.ps1 -ZipPath 'C:\Users\Sahil\Downloads\java-21-openjdk-21.0.4.0.7-1.win.jdk.x86_64.zip'
```

3. Restart VS Code and any terminals.

4. Verify with the bundled verification script:

```powershell
cd 'C:\Users\Sahil\Downloads\JAVA DSA COURSE TUTORIAL'
.\run_verification.ps1
```

Or use the VS Code Tasks: `Terminal -> Run Task... -> Compile FirstClass` then `Run FirstClass`.

The installer now prefers a per-user install under `%LOCALAPPDATA%\Java` (no admin required). If that fails it will attempt `C:\Java` as a fallback.

Files:
- `install_jdk_and_configure.ps1` - installer which unzips, sets `JAVA_HOME` and updates user `PATH` and workspace settings.
- `.vscode/settings.json` - workspace `java.home` and runtime configuration.
- `.vscode/tasks.json` - tasks to compile and run `FirstClass.java`.
- `run_verification.ps1` - script to run `java -version`, show `JAVA_HOME`, and compile/run the sample.
