@ECHO OFF
SETLOCAL

FOR /F "tokens=1-4 delims=," %%a IN (tools-cli-essentials.csv) DO (
  IF "%%b" EQU "winget" (
    ECHO.
    ECHO Upgrading/installing %%a -- %%d
    ECHO.
    CALL :UpgradeOrInstall %%c
  )
)

GOTO :EOF

:UpgradeOrInstall
REM %1 is the package name
SET PACKAGE=%1

winget.exe list --id %PACKAGE% --exact --accept-source-agreements | findstr /i /c:"%PACKAGE%" >nul

IF %ERRORLEVEL% EQU 0 (
    ECHO ... Upgrading %PACKAGE%...
    winget upgrade --id %PACKAGE% --exact --accept-source-agreements --accept-package-agreements
) ELSE (
    echo ... Installing %PACKAGE%...
    winget install --id %PACKAGE% --exact --accept-source-agreements --accept-package-agreements
)

EXIT /B %ERRORLEVEL%

:EOF