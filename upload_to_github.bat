@echo off
echo ========================================
echo   Waitek Platform - Auto GitHub Upload
echo ========================================
echo.

cd /d "c:\Users\N.A\Desktop\WaitekApp\waitek_new"

echo [1/5] Initializing local repository...
if exist .git (
    echo .git folder already exists. Skipping init.
) else (
    git init
)

echo [2/5] Adding project files...
git add .

echo [3/5] Committing changes...
git commit -m "Initial commit: Waitek Platform (FastAPI + Flutter)"

echo [4/5] Connecting to GitHub (Deproin/Waitek-Platform)...
git branch -M main
git remote remove origin >nul 2>&1
git remote add origin https://github.com/Deproin/Waitek-Platform.git

echo [5/5] Pushing files to GitHub...
echo (Note: You might be asked to login in the popup window)
git push -u origin main --force

echo.
echo ========================================
echo   UPLOAD COMPLETE! Check your GitHub.
echo ========================================
pause
