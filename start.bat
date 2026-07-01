@echo off
echo ===================================================
echo Starting DesignHub Platform Local Web Server...
echo ===================================================
echo.
echo Open your browser and navigate to:
echo http://localhost:8000
echo.
echo Press Ctrl+C to terminate the server at any time.
echo.
python -m http.server 8000
