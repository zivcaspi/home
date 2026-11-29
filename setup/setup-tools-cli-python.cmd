@ECHO OFF
SETLOCAL

CALL %~dp0impl\setup-from-csv.cmd %~dp0tools-tools-cli-python.csv
