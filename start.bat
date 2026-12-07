@echo off
echo Starting PromptShield on http://localhost:8080 ...
if exist "%~dp0dist\PromptShield.jar" (
    java -jar "%~dp0dist\PromptShield.jar" --port 8080
) else (
    java -jar "%~dp0PromptShield.jar" --port 8080
)
pause
