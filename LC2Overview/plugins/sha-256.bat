@echo off
set fileName=sha-256_files.csv
set vfileName=sha-256_validated.csv
echo VALIDATING...
call %~dp0LC2CRC32CLI.exe %~dp0LC2Navigator2026install.exe > %~dp0LC2Navigator2026_install.exe-crc.sfv
echo VALIDATING  app
dir /b /s *.* > %fileName%
type nul> %~dp0%vfileName%
for /f "usebackq tokens=1-4 delims=|" %%a in ("%fileName%") do (
	%~dp0../../lc2stream-sha256-cli/lc2stream-sha256-cli.exe "%%a" >> %~dp0%vfileName%
	%~dp0../../lc2stream-sha256-cli/lc2stream-sha256-cli.exe "%%a" > %~dp0%%~na.%%~xa.sha256.sfv
)
echo done.