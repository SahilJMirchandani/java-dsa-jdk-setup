param(
    [string]$ZipPath = "C:\\Users\\Sahil\\Downloads\\java-21-openjdk-21.0.4.0.7-1.win.jdk.x86_64.zip",
    [string]$InstallRoot = "$env:LOCALAPPDATA\\Java"
)

Write-Host "ZipPath: $ZipPath"
Write-Host "InstallRoot: $InstallRoot"

if (-not (Test-Path $ZipPath)) {
    Write-Error "Zip file not found: $ZipPath"
    exit 1
}

if (-not (Test-Path $InstallRoot)) {
    New-Item -Path $InstallRoot -ItemType Directory -Force | Out-Null
}

try {
    Expand-Archive -Path $ZipPath -DestinationPath $InstallRoot -Force
} catch {
    Write-Warning "Failed to extract to $InstallRoot: $($_.Exception.Message)"
    # Fallback to system-wide location if permission allows
    $fallback = 'C:\\Java'
    Write-Host "Attempting fallback install location: $fallback"
    if (-not (Test-Path $fallback)) { New-Item -Path $fallback -ItemType Directory -Force | Out-Null }
    Expand-Archive -Path $ZipPath -DestinationPath $fallback -Force
    $InstallRoot = $fallback
}

# Find the extracted JDK folder (assumes the zip contains one top-level folder)
$extracted = Get-ChildItem -Path $InstallRoot -Directory | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if (-not $extracted) {
    Write-Error "Could not locate extracted JDK folder under $InstallRoot"
    exit 1
}

$jdkPath = $extracted.FullName
$binPath = Join-Path $jdkPath "bin"

Write-Host "Detected JDK at: $jdkPath"

# Update user PATH to include JDK bin
$userPath = [Environment]::GetEnvironmentVariable('Path','User')
if ($userPath -notmatch [regex]::Escape($binPath)) {
    if ([string]::IsNullOrEmpty($userPath)) { $newPath = $binPath } else { $newPath = "$userPath;$binPath" }
    [Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
    Write-Host "Updated user PATH to include: $binPath"
} else {
    Write-Host "User PATH already contains: $binPath"
}

# Set JAVA_HOME for user
[Environment]::SetEnvironmentVariable('JAVA_HOME', $jdkPath, 'User')
Write-Host "Set JAVA_HOME to: $jdkPath"

# Optionally update workspace .vscode/settings.json
$workspaceSettings = Join-Path (Split-Path -Parent $PSScriptRoot) ".vscode\settings.json"
if (Test-Path $workspaceSettings) {
    try {
        $json = Get-Content $workspaceSettings -Raw | ConvertFrom-Json
    } catch {
        $json = @{}
    }
} else {
    $settingsDir = Join-Path (Split-Path -Parent $PSScriptRoot) ".vscode"
    if (-not (Test-Path $settingsDir)) { New-Item -Path $settingsDir -ItemType Directory -Force | Out-Null }
    $json = @{}
}

$json."java.home" = $jdkPath
$json."java.configuration.runtimes" = @(
    @{
        name = "JavaSE-21";
        path = $jdkPath;
        default = $true
    }
)

# Write settings back
$json | ConvertTo-Json -Depth 5 | Set-Content -Path $workspaceSettings -Encoding UTF8
Write-Host "Updated workspace settings: $workspaceSettings"

Write-Host "Done. Restart terminals and VS Code for environment changes to take effect. Then run: java -version"
