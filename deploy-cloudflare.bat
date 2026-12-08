@echo off
REM Pedalinge auf Cloudflare Pages hochladen (beim ersten Mal: Browser-Login bestaetigen)
cd /d "%~dp0"
npx wrangler pages deploy . --project-name pedalinge --branch main
pause
