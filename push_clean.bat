@echo off
echo 🧹 Creating clean branch without large cache files...

set GIT_PATH="C:\Users\alvi\AppData\Local\Programs\Git\bin\git.exe"

echo 📋 Creating new clean branch...
%GIT_PATH% checkout --orphan clean-branch

echo 📁 Adding all files except .next cache...
%GIT_PATH% add .
%GIT_PATH% reset HEAD .next/

echo 💾 Committing clean codebase...
%GIT_PATH% commit -m "Clean IOMS POS codebase without webpack cache files"

echo 📤 Pushing clean branch to nomanalvi repository...
%GIT_PATH% push nomanalvi clean-branch:main

echo ✅ Clean push completed!
pause
