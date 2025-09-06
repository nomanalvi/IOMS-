# PowerShell script to clean up large files and push to GitHub
Write-Host "🧹 Cleaning up large files from git repository..." -ForegroundColor Yellow

# Set git path
$gitPath = "C:\Users\alvi\AppData\Local\Programs\Git\bin\git.exe"

# Check if git exists
if (Test-Path $gitPath) {
    Write-Host "✅ Found Git at: $gitPath" -ForegroundColor Green
} else {
    Write-Host "❌ Git not found. Please ensure Git is installed." -ForegroundColor Red
    exit 1
}

# Function to run git commands
function Invoke-Git {
    param([string]$Command)
    
    $fullCommand = "& `"$gitPath`" $Command"
    Write-Host "Running: git $Command" -ForegroundColor Blue
    
    try {
        Invoke-Expression $fullCommand
        return $LASTEXITCODE
    } catch {
        Write-Host "Error: $_" -ForegroundColor Red
        return 1
    }
}

# Remove large files from git tracking
Write-Host "📂 Removing .next cache files..." -ForegroundColor Yellow
Invoke-Git "rm -r --cached .next/cache/" 2>$null
Invoke-Git "rm -r --cached .next/trace/" 2>$null
Invoke-Git "rm -r --cached .next/static/chunks/" 2>$null
Invoke-Git "rm -r --cached .next/" 2>$null
Invoke-Git "rm -r --cached node_modules/" 2>$null
Invoke-Git "rm -r --cached dist/" 2>$null
Invoke-Git "rm -r --cached out/" 2>$null

Write-Host "✅ Removed large files from git tracking" -ForegroundColor Green

# Add gitignore
Write-Host "📝 Adding .gitignore..." -ForegroundColor Yellow
Invoke-Git "add .gitignore"

# Commit the cleanup
Write-Host "💾 Committing cleanup..." -ForegroundColor Yellow
Invoke-Git 'commit -m "CLEANUP: Remove large webpack cache and build files - Removed files causing GitHub push failures - Updated gitignore to prevent future issues - Repository size significantly reduced - Ready for successful GitHub push"'

# Configure git for better handling
Write-Host "⚙️ Configuring git for large repositories..." -ForegroundColor Yellow
Invoke-Git "config http.postBuffer 524288000"
Invoke-Git "config http.maxRequestBuffer 100M" 
Invoke-Git "config core.compression 0"

# Push to GitHub
Write-Host "📤 Pushing to GitHub..." -ForegroundColor Yellow
$pushResult = Invoke-Git "push origin Noman"

if ($pushResult -eq 0) {
    Write-Host "🎉 Successfully pushed to GitHub!" -ForegroundColor Green
} else {
    Write-Host "⚠️ Push encountered issues. Try running manually in Git Bash." -ForegroundColor Yellow
}

Write-Host "✅ Cleanup script completed!" -ForegroundColor Green
