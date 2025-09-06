@echo off
echo 🔄 Updating Git Remote to nomanalvi/IOMS- repository...

set GIT_PATH="C:\Users\alvi\AppData\Local\Programs\Git\bin\git.exe"

echo 📍 Current remote configuration:
%GIT_PATH% remote -v

echo 🆕 Adding new remote 'nomanalvi' for your repository...
%GIT_PATH% remote add nomanalvi https://github.com/nomanalvi/IOMS-.git

echo 📍 Updated remote configuration:
%GIT_PATH% remote -v

echo 📝 Configuring Git for optimal push performance...
%GIT_PATH% config http.postBuffer 524288000
%GIT_PATH% config http.maxRequestBuffer 100M
%GIT_PATH% config core.compression 0

echo 📤 Pushing to nomanalvi repository...
%GIT_PATH% push nomanalvi Noman

echo ✅ Push to nomanalvi/IOMS- completed!
pause
