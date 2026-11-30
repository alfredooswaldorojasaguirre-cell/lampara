@echo off
chcp 65001 >nul
title Lampara - crear APK para Android
cd /d "%~dp0lampara-app"
echo.
echo === Crear el archivo APK de Lampara (gratis, en los servidores de Expo) ===
echo Si te pregunta algo, responde Y (si) y presiona Enter.
echo La construccion tarda entre 10 y 30 minutos. Al final aparece un enlace para descargar el APK.
echo.
call npx --yes eas-cli@latest build -p android --profile preview
echo.
echo Copia el enlace que aparece arriba: con el se instala la app en cualquier Android.
pause
