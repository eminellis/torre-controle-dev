---
description: Garante commit/push e sincroniza a Torre de Controle (PROMPTS_LOG.md) antes de trocar de máquina (modo híbrido WSL2 no trabalho e leve no Windows).
---

Detecte automaticamente o sistema operacional atual antes de executar:

### Cenário A: Linux / WSL2 (Estação de Trabalho)
Trabalhe no filesystem nativo do WSL2 (`~/projetos/emater`), nunca em `/mnt/d`.
1. **Varrer pendências:** Em `emater-api`, `emater-web` e `torre-controle`, rode `git status -s` e `git log @{u}..HEAD --oneline`. Se houver arquivos não commitados ou commits não enviados, alerte e pergunte se deseja commitar/enviar antes de encerrar.
2. **Conferir `PROMPTS_LOG.md`:** Confirme que todos os prompts da sessão estão em `~/projetos/emater/torre-controle/PROMPTS_LOG.md` com Data (`DD/MM`), Status (`✅ Rodado` ou `🔄 Parcial`), Branch e Commit curto. Releia o arquivo antes de editar.
3. **Sincronizar a Torre:** Em `~/projetos/emater/torre-controle`, rode `git pull --rebase --autostash`; se houver alterações, `git add PROMPTS_LOG.md`, commit `chore(log): encerrar sessao e sincronizar` e `git push`.

### Cenário B: Windows (Notebook ASUS — Modo Leve)
1. **Não exigir Docker nem WSL2.**
2. **Varrer pendências:** No diretório atual (`D:\GitHub\EMATER`), rode `git status -s` e `git log @{u}..HEAD --oneline`. Alerte sobre alterações não commitadas ou não enviadas.
3. **Conferir `PROMPTS_LOG.md`:** Garanta que os prompts da sessão estão registrados com Data, Status, Branch e Commit curto. Releia o arquivo antes de editar.
4. **Sincronizar a Torre:** Rode `git pull --rebase --autostash`; se houver alterações, `git add PROMPTS_LOG.md`, commit `chore(log): encerrar sessao e sincronizar` e `git push`.

### Confirmação (Obrigatória em ambos os cenários)
Informe o ambiente detectado (`WSL2-Ubuntu` ou `Windows-ASUS`) e se `PROMPTS_LOG.md` e as branches trabalhadas estão sincronizados no GitHub, prontos para a outra máquina.
