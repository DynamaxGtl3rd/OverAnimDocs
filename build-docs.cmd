@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0build-docs.ps1" %*
