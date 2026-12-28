@echo off
title Alpine Works
if not exist "%~dp0Outils\installer.ps1" goto manque
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Outils\installer.ps1"
goto fin
:manque
echo.
echo   Extrais d'abord tout le zip : clic droit, Extraire tout. Puis relance INSTALLER.
echo   Extract the whole zip first: right-click, Extract All. Then run INSTALLER again.
:fin
echo.
pause
