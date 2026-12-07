param(
    [ValidateSet("build", "test", "serve", "cli", "verify-md")]
    [string]$Action = "serve",
    [int]$Port = 8080,
    [string]$Prompt = "",
    [string]$MdFile = "prompts/PROMPT_UPDATES.md",
    [string]$OutMd = "PROMPT_UPDATES_VERIFIED.md"
)

$ErrorActionPreference = "Stop"
$OutDir = "out"
if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }

$Sources = Get-ChildItem -Path "src" -Recurse -Filter "*.java" | ForEach-Object { $_.FullName }
& javac -encoding UTF-8 -d $OutDir $Sources
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

switch ($Action) {
    "build" {
        Write-Host "Build succeeded -> $OutDir"
    }
    "test" {
        $TestSources = Get-ChildItem -Path "test" -Recurse -Filter "*.java" | ForEach-Object { $_.FullName }
        & javac -encoding UTF-8 -cp $OutDir -d $OutDir $TestSources
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
        & java -cp $OutDir com.promptshield.PromptShieldTest
        exit $LASTEXITCODE
    }
    "cli" {
        & java -cp $OutDir com.promptshield.cli.PromptShieldCLI --prompt $Prompt
        exit $LASTEXITCODE
    }
    "verify-md" {
        & java -cp $OutDir com.promptshield.cli.PromptShieldCLI --verify-md $MdFile --out $OutMd
        exit $LASTEXITCODE
    }
    "serve" {
        Write-Host "Starting PromptShield server on http://localhost:$Port ..."
        & java -cp $OutDir com.promptshield.server.PromptShieldServer --port $Port
    }
}
