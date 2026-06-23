Write-Host "=== Java Version ==="
try {
    java -version
} catch {
    Write-Error "'java' not found in PATH"
}

Write-Host "`n=== JAVA_HOME (User) ==="
[Environment]::GetEnvironmentVariable('JAVA_HOME','User') | Write-Host

Write-Host "`n=== Compile and Run FirstClass.java ==="
if (Test-Path "FirstClass.java") {
    javac FirstClass.java
    if ($LASTEXITCODE -eq 0) {
        java FirstClass
    } else {
        Write-Error "Compilation failed"
    }
} else {
    Write-Error "FirstClass.java not found in workspace root"
}
