Write-Host "Using PATH from User & Machine to set session environment"
$env:PATH = [Environment]::GetEnvironmentVariable('Path','User') + ';' + [Environment]::GetEnvironmentVariable('Path','Machine')
$env:JAVA_HOME = [Environment]::GetEnvironmentVariable('JAVA_HOME','User')

Write-Host "JAVA_HOME = $env:JAVA_HOME"
java -version
javac -version

Write-Host "Compiling FirstClass.java"
javac FirstClass.java
if ($LASTEXITCODE -ne 0) { Write-Error 'Compilation failed'; exit $LASTEXITCODE }

Write-Host "Running FirstClass"
java FirstClass
