@echo off
cd /d "%~dp0"
if not exist "Xeque-Bomb.exe" (
  echo Xeque-Bomb.exe nao foi encontrado. Extraia o ZIP inteiro antes de abrir.
  pause
  exit /b 1
)
start "" "Xeque-Bomb.exe"
