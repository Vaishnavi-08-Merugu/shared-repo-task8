@echo off
setlocal enabledelayedexpansion

if exist artifacts (
  rmdir /s /q artifacts
)
mkdir artifacts

echo Compiling Java sources...
for %%f in (*.java) do (
  echo Compiling %%f
  javac "%%f"
  if errorlevel 1 exit /b 1
)

echo Running Report...
java Report > artifacts/stdout.txt 2> artifacts/stderr.txt

if exist artifact.txt copy artifact.txt artifacts\

for %%c in (*.class) do (
  copy "%%c" "artifacts\" >nul
)

echo Build finished. Artifacts stored in artifacts/
endlocal
exit /b 0
