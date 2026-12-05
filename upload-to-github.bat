@echo off
setlocal
echo ==================================================
echo   Moonlit Ruins - one-click upload to GitHub
echo ==================================================

where git >nul 2>nul || goto :nogit

if not exist .git (
  echo [1/5] Initializing repository...
  git init -b main || goto :fail
) else (
  echo [1/5] Repository already initialized.
)

git config user.email >nul 2>nul || goto :identity
goto :stage

:identity
echo First-time setup: tell Git who you are.
set /p GITNAME=Your name:
set /p GITMAIL=Your email:
git config --global user.name "%GITNAME%"
git config --global user.email "%GITMAIL%"

:stage
echo [2/5] Staging all files...
git add -A
echo [3/5] Committing...
git commit -m "Moonlit Ruins: release" || echo Nothing new to commit, continuing.

echo [4/5] Setting remote...
set /p REMOTE=Enter repo URL (e.g. https://github.com/USER/moonlit-ruins.git):
if "%REMOTE%"=="" goto :noremote
git remote remove origin >nul 2>nul
git remote add origin "%REMOTE%"

echo [5/5] Pushing to GitHub...
git push -u origin main || goto :fail

echo.
echo SUCCESS!
echo Next step: open your repo on GitHub, then
echo Settings -^> Pages -^> Source: GitHub Actions
echo Your game will be live at:
echo   https://YOUR-NAME.github.io/REPO-NAME/
goto :end

:nogit
echo [X] Git not found. Install it first: https://git-scm.com/downloads
goto :end

:noremote
echo [X] No repo URL provided. Aborting.
goto :end

:fail
echo [X] A git step failed. Read the messages above.
goto :end

:end
echo.
pause
