@echo off
echo 🚀 Starting Git Push to GitHub...

set GIT_PATH="C:\Users\alvi\AppData\Local\Programs\Git\bin\git.exe"

echo 📝 Configuring Git for large repository handling...
%GIT_PATH% config http.postBuffer 524288000
%GIT_PATH% config http.maxRequestBuffer 100M
%GIT_PATH% config core.compression 0

echo 📤 Pushing to GitHub (this may take a few minutes)...
%GIT_PATH% push origin Noman

echo ✅ Push operation completed!
pause
