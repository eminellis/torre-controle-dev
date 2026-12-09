---
description: Sincroniza repositórios no WSL2 (ext4), atualiza a Torre de Controle (PROMPTS_LOG.md) e carrega o contexto da sessão.
---

Execute os passos abaixo no filesystem nativo do WSL2 (`~/projetos/emater`):

1. **Validar ambiente WSL2:** Confirme com `df -T .` que estamos no filesystem `ext4` e que o Docker Desktop está respondendo (`docker ps`).
2. **Sincronizar Torre de Controle (`PROMPTS_LOG.md`):**
   - Acesse `~/projetos/emater/torre-controle` e execute `git pull --rebase --autostash`.
   - Leia `~/projetos/emater/torre-controle/PROMPTS_LOG.md` para identificar o último prompt executado, pendências da semana atual (`[MM-SX-EMATER-...]`) e a máquina de origem.
3. **Sincronizar repositórios ativos (`emater-api` e `emater-web`):**
   - Em cada repositório dentro de `~/projetos/emater`, exiba a branch atual (`git branch --show-current`), status local (`git status -s`) e execute `git pull --rebase` se a árvore estiver limpa.
4. **Resumo de Abertura:** Apresente em no máximo 8 linhas:
   - Branch ativa de cada repositório no WSL2.
   - Último prompt registrado no `PROMPTS_LOG.md` e próximo item pendente.
