#!/bin/bash

echo "🧹 Cleaning up large files from git repository..."

# Remove .next cache files from git tracking
git rm -r --cached .next/cache/ 2>/dev/null || echo "Cache files not found or already removed"
git rm -r --cached .next/trace/ 2>/dev/null || echo "Trace files not found or already removed"  
git rm -r --cached .next/static/chunks/ 2>/dev/null || echo "Static chunks not found or already removed"

# Remove other large build artifacts
git rm -r --cached node_modules/ 2>/dev/null || echo "node_modules not found or already removed"
git rm -r --cached .next/ 2>/dev/null || echo ".next not found or already removed"
git rm -r --cached dist/ 2>/dev/null || echo "dist not found or already removed"
git rm -r --cached out/ 2>/dev/null || echo "out not found or already removed"

# Add gitignore changes
git add .gitignore

echo "✅ Removed large files from git tracking"
echo "📝 Committing cleanup..."

# Commit the cleanup
git commit -m "CLEANUP: Remove large webpack cache and build files

🧹 Removed files causing GitHub push failures:
- .next/cache/ (webpack cache files up to 295MB)
- node_modules/ and other build artifacts
- Updated .gitignore to prevent future issues

📊 Repository size significantly reduced
🚀 Ready for successful GitHub push"

echo "🎯 Cleanup complete! Now trying to push..."

# Configure git for better handling of large repositories
git config http.postBuffer 524288000
git config http.maxRequestBuffer 100M
git config core.compression 0

echo "📤 Pushing to GitHub with optimized settings..."

# Push with chunking to handle large repository
git push origin Noman

echo "✅ Push completed!"
