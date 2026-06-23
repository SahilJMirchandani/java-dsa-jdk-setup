$jdk = 'C:\Java\java-21-openjdk-21.0.4.0.7-1.win.jdk.x86_64\bin'
if (-not (Test-Path $jdk)) {
    Write-Host "MISSING: $jdk"
    exit 1
}
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if ($userPath -notmatch [regex]::Escape($jdk)) {
    if ([string]::IsNullOrEmpty($userPath)) {
        $newPath = $jdk
    } else {
        $newPath = "$userPath;$jdk"
    }
    [Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
    Write-Host 'UPDATED'
} else {
    Write-Host 'ALREADY'
}
[Environment]::GetEnvironmentVariable('Path','User') -split ';' | Where-Object { $_ -eq $jdk }
