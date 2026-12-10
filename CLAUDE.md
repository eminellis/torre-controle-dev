# Torre de Controle Global — ~/projetos/emater/torre-controle (WSL2, ext4)

## Sincronização e Rastreio (`PROMPTS_LOG.md`)
- Aplica-se a **todos os projetos** em `~/projetos/emater` (EMATER e futuros). Trabalhe sempre no filesystem nativo do WSL2, nunca em `/mnt/d`.
- Antes de ler `~/projetos/emater/torre-controle/PROMPTS_LOG.md`, rode `git -C ~/projetos/emater/torre-controle pull --rebase --autostash` para trazer alterações do Notebook Asus ou do Antigravity (ou use `/iniciar`).
- Ao finalizar qualquer prompt etiquetado `[MM-S[1..5]-SISTEMA-MOD-NN]` e commitar no repositório do projeto:
  1. Releia `~/projetos/emater/torre-controle/PROMPTS_LOG.md` imediatamente antes de editar.
  2. Preencha Data (`DD/MM`), Status (`✅ Rodado (Claude)` ou `🔄 Parcial (Claude)`), Branch (`git branch --show-current`) e Commit (`git rev-parse --short HEAD`).
  3. Em `torre-controle`, rode `git add PROMPTS_LOG.md && git commit -m "chore(log): atualiza <ID> via Claude" && git push` (ou use `/encerrar`).
- O `../CLAUDE.md` do workspace é um symlink para `CLAUDE.workspace.md` (versionado aqui); `sync-torre.ps1` o sincroniza junto com o `PROMPTS_LOG.md`. Em máquinas sem a Torre no WSL2, recrie com `ln -s torre-controle/CLAUDE.workspace.md ../CLAUDE.md`.
- Para sincronizar a partir do Windows, `sync-torre.ps1` executa o pull/commit/push da Torre dentro do WSL2.
- No Notebook ASUS (Windows, modo leve), a Torre fica em `D:\GitHub`: `sync-torre.ps1` detecta que nao ha Torre no WSL2 e faz pull/commit/push localmente, sem exigir Docker nem WSL2.
