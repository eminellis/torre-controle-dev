# ==============================================================================
# sync-torre.ps1 - Sincroniza Torre de Controle (PROMPTS_LOG.md) via WSL2
# ==============================================================================
$ErrorActionPreference = "Stop"

# Caminho dentro do Ubuntu (ajuste o nome da pasta da Torre se necessário)
$wslBaseDir  = "~/projetos/emater"
$wslTorreDir = "~/projetos/emater/torre-controle"

Write-Host "[Sync-Torre] Sincronizando repositório da Torre no WSL2..." -ForegroundColor Cyan

# 1. Puxa atualizações remotas (do notebook de casa ou da estação do trabalho)
wsl -d Ubuntu -e bash -lc "cd $wslTorreDir && git pull --rebase --autostash"

# 2. Verifica se há alterações locais não enviadas no PROMPTS_LOG.md e faz push
$hasChanges = wsl -d Ubuntu -e bash -lc "cd $wslTorreDir && git status --porcelain"
if ($hasChanges) {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm"
    $hostName  = $env:COMPUTERNAME
    wsl -d Ubuntu -e bash -lc "cd $wslTorreDir && git add PROMPTS_LOG.md && git commit -m 'chore(torre): atualiza PROMPTS_LOG [$hostName $timestamp]' && git push"
    Write-Host "[OK] PROMPTS_LOG.md sincronizado com o GitHub." -ForegroundColor Green
} else {
    Write-Host "[OK] Nenhuma alteração pendente em PROMPTS_LOG.md." -ForegroundColor Green
}

# 3. Exibe resumo rápido das branches ativas nos repositórios do WSL2
Write-Host "`n[Status dos repositórios em $wslBaseDir]" -ForegroundColor Cyan
wsl -d Ubuntu -e bash -lc "for d in $wslBaseDir/*/.git; do repo=\$(dirname \"\$d\"); echo \"\$(basename \$repo): \$(git -C \"\$repo\" branch --show-current)\"; done"