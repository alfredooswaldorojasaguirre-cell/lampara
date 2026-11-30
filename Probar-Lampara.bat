@echo off
chcp 65001 >nul
title Lampara - probar la app
cd /d "%~dp0"
echo.
echo === Lampara: preparar y abrir la app ===
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo No se encontro Node.js. Instalando Node.js LTS con winget...
  winget install -e --id OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
  echo.
  echo Node.js instalado. Cierra esta ventana y vuelve a abrir Probar-Lampara.bat.
  pause
  exit /b
)
if not exist "lampara-app\package.json" (
  echo Descomprimiendo lampara-app.zip...
  powershell -NoProfile -Command "Expand-Archive -Force 'lampara-app.zip' '.'"
)
cd lampara-app
echo Revisando los componentes de la app (la primera vez tarda varios minutos)...
call npm install --no-audit --no-fund
echo.
echo Abriendo la app. Escanea el codigo QR con la app Expo Go de tu telefono.
echo (El telefono y la computadora deben estar en la misma red WiFi.)
echo.
call npx expo start
pause
