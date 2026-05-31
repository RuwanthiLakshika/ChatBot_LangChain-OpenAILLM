@echo off
REM Setup Google API Key from .env and launch Jupyter Notebook
setlocal enabledelayedexpansion

echo.
echo ============================================
echo Chatbot Setup (Jupyter)
echo ============================================
echo.

REM Load .env file to set environment variables
if exist "app\.env" (
    for /f "tokens=1,2 delims==" %%a in (app\.env) do (
        if "%%a"=="GOOGLE_API_KEY" set GOOGLE_API_KEY=%%b
    )
)

REM Check if API key is set
if not defined GOOGLE_API_KEY (
    echo ERROR: GOOGLE_API_KEY not found
    echo.
    echo Please make sure app\.env contains:
    echo   GOOGLE_API_KEY=your_api_key_here
    echo.
    pause
    exit /b 1
)

echo GOOGLE_API_KEY loaded from app\.env
echo.

REM Install dependencies if needed
echo Installing dependencies...
pip install -q langchain langchain-google-genai google-generativeai python-dotenv fastapi uvicorn

echo.
echo ============================================
echo Launching Jupyter Notebook...
echo ============================================
echo.

REM Launch Jupyter from app directory
cd app
jupyter notebook 01_chatbot_langchain_openai.ipynb

pause
