---
description: Garante commit/push das branches de código e sincroniza o PROMPTS_LOG.md antes de trocar de máquina
---

1. Varra os repositórios Git dentro de `D:\GitHub` (até 2 níveis de profundidade):
   - Liste qualquer repositório com **arquivos modificados não commitados** (`git status --short`) ou **commits locais ainda não enviados** (`git log @{u}..HEAD --oneline 2>$null`).
   - Se houver pendências de commit ou `git push` nos repositórios de código, alerte imediatamente e pergunte se deseja commitar/enviar antes de encerrar.
2. Confira se todos os prompts executados na sessão atual estão devidamente registrados em `D:\GitHub\PROMPTS_LOG.md` com Data (`DD/MM`), Status (`✅ Rodado` ou `🔄 Parcial`), Branch e Commit curto.
3. Execute `powershell -ExecutionPolicy Bypass -File D:\GitHub\sync-torre.ps1 -Message "chore(log): encerrar sessao e sincronizar"`.
4. Confirme que tanto o `PROMPTS_LOG.md` quanto as branches trabalhadas estão sincronizados no GitHub e prontos para a outra máquina.