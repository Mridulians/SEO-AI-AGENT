@echo off
cd /d "%~dp0"
py -3 seo_agent.py
if errorlevel 1 pause
