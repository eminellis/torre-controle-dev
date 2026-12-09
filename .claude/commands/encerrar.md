---
description: Garante commit/push dos repositórios no WSL2 (ext4) e sincroniza a Torre de Controle (PROMPTS_LOG.md) antes de trocar de máquina.
---

Execute os passos abaixo no filesystem nativo do WSL2 (`~/projetos/emater`), nunca em `/mnt/d`:

1. **Varrer pendências:** Em `emater-api`, `emater-web` e `torre-controle`, rode `git status -s` e `git log @{u}..HEAD --oneline`. Se houver arquivos não commitados ou commits não enviados, alerte e pergunte se deseja commitar/enviar antes de encerrar.
2. **Conferir `PROMPTS_LOG.md`:** Confirme que todos os prompts da sessão estão em `~/projetos/emater/torre-controle/PROMPTS_LOG.md` com Data (`DD/MM`), Status (`✅ Rodado` ou `🔄 Parcial`), Branch e Commit curto. Releia o arquivo antes de editar.
3. **Sincronizar a Torre:** Em `~/projetos/emater/torre-controle`, rode `git pull --rebase --autostash`; se houver alterações, `git add PROMPTS_LOG.md`, commit `chore(log): encerrar sessao e sincronizar` e `git push`.
4. **Confirmar:** Informe se `PROMPTS_LOG.md` e as branches trabalhadas estão sincronizados no GitHub, prontos para a outra máquina.
