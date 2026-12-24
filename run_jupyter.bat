@echo off
title Jupyter Notebook - D:\dammlea (stock_ai)
cd /d "D:\dammlea"
call "C:\Users\Public\miniconda3\Scripts\activate.bat" stock_ai
if errorlevel 1 (
    echo [ERROR] Failed to activate stock_ai environment.
    pause
    exit /b 1
)
echo Starting Jupyter Notebook in D:\dammlea (port 8895, env: stock_ai)...
jupyter notebook --ServerApp.root_dir="D:\dammlea" --port=8895
pause
