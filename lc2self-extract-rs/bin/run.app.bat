@echo off
REM call lc2self-extract-app.exe --help
call lc2self-extract-app.exe -r test.resource -l
call lc2self-extract-app.exe -r test.resource --extract-dir .\