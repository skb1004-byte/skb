# Deployment script for aisulusia.com
# This script pushes all changes to GitHub and triggers Cloudflare Pages deployment

Write-Host "Deploying aisulusia.com fixes..." -ForegroundColor Green

# Navigate to project directory
$projectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectDir

# Verify git is initialized
if (-not (Test-Path ".git")) {
    Write-Host "Error: Not a git repository!" -ForegroundColor Red
    exit 1
}

# Show current status
Write-Host "`nCurrent git status:" -ForegroundColor Cyan
git status

# Add all changes
Write-Host "`nAdding all changes..." -ForegroundColor Cyan
git add .

# Commit changes
$commitMsg = "Fix: Replace stub video files with actual MP4 content and add image assets for gallery items"
Write-Host "`nCreating commit..." -ForegroundColor Cyan
git commit -m $commitMsg

# Push to GitHub
Write-Host "`nPushing to GitHub (this will trigger Cloudflare Pages deployment)..." -ForegroundColor Cyan
git push origin main

Write-Host "`n✓ Deployment initiated!" -ForegroundColor Green
Write-Host "The GitHub Actions pipeline will now:" -ForegroundColor Green
Write-Host "  1. Run 'npm install'" -ForegroundColor Green
Write-Host "  2. Run 'npm run build'" -ForegroundColor Green
Write-Host "  3. Deploy to Cloudflare Pages" -ForegroundColor Green
Write-Host "`nDeployment should complete in 2-5 minutes." -ForegroundColor Yellow
Write-Host "Visit https://aisulusia.com/ to verify the fixes are live." -ForegroundColor Yellow
