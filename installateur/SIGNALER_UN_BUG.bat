@echo off
title Alpine Works
if not exist "%~dp0Outils\rapport.ps1" goto manque
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Outils\rapport.ps1"
goto fin
:manque
echo.
echo   Extrais d'abord tout le zip : clic droit, Extraire tout. Puis relance SIGNALER_UN_BUG.
echo   Extract the whole zip first: right-click, Extract All. Then run SIGNALER_UN_BUG again.
:fin
echo.
pause
