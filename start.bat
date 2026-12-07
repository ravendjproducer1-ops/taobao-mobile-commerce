@echo off
cd /d "%~dp0"
if not exist node_modules call npm install
if not exist dist call npm run build
echo Open http://localhost:3000
node server\index.js
pause
