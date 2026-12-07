param([string]$Message = "chore(log): sync automatico PROMPTS_LOG")
Set-Location "D:\GitHub"
if (-not (Test-Path ".git")) { exit 0 }

$hasRemote = git remote
if ($hasRemote) {
    git pull --rebase --autostash origin main 2>$null
}

$changes = git status --porcelain
if ($changes) {
    git add PROMPTS_LOG.md CLAUDE.md github-master.code-workspace .gitignore .agents .claude sync-torre.ps1
    git commit -m $Message 2>$null
    if ($hasRemote) {
        git push origin main 2>$null
    }
}