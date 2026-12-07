@echo off
setlocal
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

set "APP_DIR=%ROOT%\app"
set "PROFILE_DIR=%ROOT%\profile"
set "TPL_FILE=%APP_DIR%\distribution\policies.template.json"
set "POL_FILE=%APP_DIR%\distribution\policies.json"

if not exist "%PROFILE_DIR%" mkdir "%PROFILE_DIR%"

if exist "%ROOT%\custom_config.json" (
    if not defined MOZ_CUSTOM_CFG set "MOZ_CUSTOM_CFG=%ROOT%\custom_config.json"
)

REM Dynamically resolve current folder URI for offline bundled extensions (UTF-8 no BOM)
if exist "%TPL_FILE%" (
    powershell.exe -NoProfile -ExecutionPolicy Bypass -Command ^
        "$extDir = Join-Path $env:APP_DIR 'distribution\extensions'; " ^
        "if (-not (Test-Path -LiteralPath $extDir)) { New-Item -ItemType Directory -Path $extDir -Force | Out-Null }; " ^
        "$extUri = ([System.Uri](Resolve-Path -LiteralPath $extDir).Path).AbsoluteUri.TrimEnd('/'); " ^
        "$raw = [System.IO.File]::ReadAllText($env:TPL_FILE, [System.Text.Encoding]::UTF8); " ^
        "$out = $raw.Replace('__PORTABLE_EXTENSIONS_URI__', $extUri); " ^
        "[System.IO.File]::WriteAllText($env:POL_FILE, $out, [System.Text.UTF8Encoding]::new($false))"
)

start "" "%APP_DIR%\firefox.exe" -no-remote -profile "%PROFILE_DIR%" %*
endlocal
