# ==============================================================================
# sync-torre.ps1 - Sincroniza a Torre de Controle (PROMPTS_LOG.md) - modo hibrido
#   - Se a Torre existir no WSL2 (estacao do trabalho): executa via WSL2.
#   - Caso contrario (Notebook ASUS): executa localmente em D:\GitHub, sem WSL2/Docker.
# Uso: sync-torre.ps1 [-Message "chore(log): ..."]
# ==============================================================================
param([string]$Message = "")
$ErrorActionPreference = "Stop"

$wslBaseDir  = "~/projetos/emater"
$wslTorreDir = "~/projetos/emater/torre-controle"
$localTorre  = $PSScriptRoot

function Test-TorreWsl {
    if (-not (Get-Command wsl -ErrorAction SilentlyContinue)) { return $false }
    $null = wsl -d Ubuntu -e bash -lc "test -d $wslTorreDir/.git" 2>$null
    return ($LASTEXITCODE -eq 0)
}

if (Test-TorreWsl) {
    Write-Host "[Sync-Torre] Ambiente: WSL2-Ubuntu" -ForegroundColor Cyan
    $msg = if ($Message) { $Message } else { "chore(torre): atualiza PROMPTS_LOG [$($env:COMPUTERNAME) $(Get-Date -Format 'yyyy-MM-dd HH:mm')]" }
    wsl -d Ubuntu -e bash -lc "cd $wslTorreDir && git pull --rebase --autostash"
    $hasChanges = wsl -d Ubuntu -e bash -lc "cd $wslTorreDir && git status --porcelain"
    if ($hasChanges) {
        wsl -d Ubuntu -e bash -lc "cd $wslTorreDir && git add PROMPTS_LOG.md CLAUDE.workspace.md && git commit -m '$msg' && git push"
        Write-Host "[OK] PROMPTS_LOG.md sincronizado com o GitHub." -ForegroundColor Green
    } else {
        Write-Host "[OK] Nenhuma alteracao pendente em PROMPTS_LOG.md." -ForegroundColor Green
    }
    Write-Host "`n[Status dos repositorios em $wslBaseDir]" -ForegroundColor Cyan
    wsl -d Ubuntu -e bash -lc "for d in $wslBaseDir/*/.git; do repo=`${d%/.git}; echo `${repo##*/}: `$(git -C `$repo branch --show-current); done"
}
else {
    Write-Host "[Sync-Torre] Ambiente: Windows-ASUS (modo leve, sem WSL2)" -ForegroundColor Cyan
    $msg = if ($Message) { $Message } else { "chore(log): sync automatico PROMPTS_LOG" }
    Set-Location $localTorre
    if (-not (Test-Path ".git")) { Write-Host "[ERRO] $localTorre nao e um repositorio Git." -ForegroundColor Red; exit 1 }

    git pull --rebase --autostash origin main
    if ($LASTEXITCODE -ne 0) { Write-Host "[ERRO] git pull falhou." -ForegroundColor Red; exit 1 }

    if (git status --porcelain -- PROMPTS_LOG.md CLAUDE.workspace.md) {
        git add PROMPTS_LOG.md CLAUDE.workspace.md
        git commit -m $msg
        git push origin main
        if ($LASTEXITCODE -ne 0) { Write-Host "[ERRO] git push falhou." -ForegroundColor Red; exit 1 }
        Write-Host "[OK] PROMPTS_LOG.md sincronizado com o GitHub." -ForegroundColor Green
    } else {
        Write-Host "[OK] Nenhuma alteracao pendente em PROMPTS_LOG.md." -ForegroundColor Green
    }
}
