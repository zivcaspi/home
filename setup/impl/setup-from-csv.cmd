@ECHO OFF
SETLOCAL

FOR /F %%a in ('ECHO PROMPT $E^| cmd') DO SET "ESC=%%a"

REM %1 - The CSV file to read
SET CSV=%1

FOR /F "tokens=1-4 delims=," %%a IN (%CSV%) DO (
  IF "%%b" EQU "winget" (

    IF DEFINED WT_SESSION ECHO %ESC%[32m
    ECHO.
    ECHO Upgrading/installing %%a -- %%d
    ECHO.
    IF DEFINED WT_SESSION ECHO %ESC%[39m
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