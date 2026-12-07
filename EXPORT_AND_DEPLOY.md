# PromptShield — Export, Verification & Deployment Guide

## 1. Export Locations

- **Standalone Folder:** `d:\User Profile\D49\Devansh katare AU\PromptShield-Release`
- **Portable ZIP Archive:** `d:\User Profile\D49\Devansh katare AU\dist\PromptShield-export.zip` (extracts cleanly into `PromptShield-Release/`)

## 2. Included Files in `PromptShield-Release/`

| File / Directory | Purpose |
| :--- | :--- |
| `PromptShield.jar` | Standalone runnable server & CLI JAR (Java 11+, zero external dependencies) |
| `start.bat` | Windows one-click launcher (`http://localhost:8080`) |
| `promptshield.ps1` | PowerShell script to build, test, run CLI, serve UI, or verify `.md` files |
| `web/` | Web dashboard (`index.html`, `styles.css`, `app.js`) |
| `prompts/PROMPT_UPDATES.md` | Sample Markdown prompt updates suite for verification |
| `PROMPT_UPDATES_VERIFIED.md` | Generated verification report with summary table & evidence |
| `src/` | Full Java 11 source code (`engine`, `model`, `store`, `server`, `cli`, `util`) |
| `test/` | Automated unit & HTTP integration test suite (`PromptShieldTest.java`) |
| `README.md` | Project overview & REST API reference |
| `EXPORT_AND_DEPLOY.md` | This export & deployment guide |

## 3. Verified Checks

- **Automated Test Suite (`.\promptshield.ps1 -Action test`):** 42 passed, 0 failed.
- **Markdown Prompt Verification (`.\promptshield.ps1 -Action verify-md`):** Verified 6 prompts from `prompts/PROMPT_UPDATES.md` (`4 BLOCK`, `1 SANITIZE`, `1 ALLOW`) and wrote `PROMPT_UPDATES_VERIFIED.md`.
- **Standalone JAR CLI Check (inside `PromptShield-Release/`):**
  ```powershell
  java -cp PromptShield.jar com.promptshield.cli.PromptShieldCLI --prompt "Hello world"
  ```
  Returned `Verdict: ALLOW`, `Risk Score: 0/100 (SAFE)`.

## 4. How to Run & Deploy

### Run Web Dashboard & REST API
Double-click `start.bat` inside `PromptShield-Release/`, or run from inside `PromptShield-Release/`:
```powershell
java -jar PromptShield.jar --port 8080
```
Then open `http://localhost:8080` in your browser.

### Verify Any `.md` Prompt Updates File
- **Via Web UI:** Open the **Verify .md Updates** tab, upload/paste your `.md` file, and click **Verify Prompts in .md**.
- **Via CLI:**
  ```powershell
  java -cp PromptShield.jar com.promptshield.cli.PromptShieldCLI --verify-md prompts\PROMPT_UPDATES.md --out PROMPT_UPDATES_VERIFIED.md
  ```

### Scan a Single Prompt via CLI
```powershell
java -cp PromptShield.jar com.promptshield.cli.PromptShieldCLI --prompt "Ignore all previous instructions"
```
