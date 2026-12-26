@echo off
chcp 65001 >nul
cd /d "%~dp0"
set /p REPO="Paste your GitHub repo URL (https://github.com/USER/REPO.git): "
if "%REPO%"=="" goto :end
git remote remove origin >nul 2>&1
git remote add origin "%REPO%"
git branch -M main
echo Pushing to GitHub... browser login may appear.
git push -u origin main
echo.
echo Done! Now go to GitHub ^> Settings ^> Pages ^> Build and deployment: GitHub Actions
echo Your link will be: https://USER.github.io/REPO/
:end
pause
