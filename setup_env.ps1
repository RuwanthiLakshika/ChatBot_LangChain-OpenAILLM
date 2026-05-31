# Setup Google API Key from .env and launch Jupyter Notebook (PowerShell)

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "Chatbot Setup (Jupyter)" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""

# Load .env file to set environment variables
$envFile = "app\.env"
if (Test-Path $envFile) {
    Get-Content $envFile | ForEach-Object {
        if ($_ -match '^GOOGLE_API_KEY=(.+)$') {
            $env:GOOGLE_API_KEY = $matches[1]
        }
    }
    Write-Host "GOOGLE_API_KEY loaded from app\.env" -ForegroundColor Cyan
} else {
    Write-Host "ERROR: app\.env not found" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please make sure app\.env contains:" -ForegroundColor Yellow
    Write-Host "  GOOGLE_API_KEY=your_api_key_here" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if API key is set
if (-not $env:GOOGLE_API_KEY) {
    Write-Host "ERROR: GOOGLE_API_KEY not found in app\.env" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Installing dependencies..." -ForegroundColor Cyan
pip install -q langchain langchain-google-genai google-generativeai python-dotenv fastapi uvicorn

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "Launching Jupyter Notebook..." -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""

# Launch Jupyter from app directory
Set-Location app
jupyter notebook 01_chatbot_langchain_openai.ipynb

Read-Host "Press Enter to exit"
