@echo off
chcp 65001 >nul
title Sukkar - OpenMuse
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js مش متثبت. هفتحلك صفحة التحميل، نزّل نسخة LTS وبعدين شغّل الملف ده تاني.
  start https://nodejs.org/en/download
  pause
  exit /b
)
call corepack enable >nul 2>nul
where pnpm >nul 2>nul || call npm install -g pnpm@9
if not exist node_modules (
  echo بنزّل المكتبات لأول مرة... (دقايق)
  call pnpm install
)
start "" http://localhost:3000
call pnpm dev
