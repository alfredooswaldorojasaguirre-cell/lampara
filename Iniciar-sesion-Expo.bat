@echo off
chcp 65001 >nul
title Lampara - iniciar sesion en Expo
cd /d "%~dp0lampara-app"
echo.
echo === Iniciar sesion en Expo ===
echo Escribe el correo (o usuario) y la contrasena de tu cuenta de expo.dev.
echo (Mientras escribes la contrasena no se ven las letras; es normal.)
echo.
call npx expo login
echo.
echo Listo. Cierra esta ventana y vuelve a abrir Probar-Lampara.bat.
pause
