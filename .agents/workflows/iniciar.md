---
description: Sincroniza a Torre de Controle (PROMPTS_LOG.md) e o contexto da sessão (modo híbrido WSL2/Docker no trabalho e leve no Windows).
---

Detecte automaticamente o sistema operacional atual antes de executar:

### Cenário A: Linux / WSL2 (Estação de Trabalho)
1. **Validar ambiente:** Confirme com `df -T .` que estamos no filesystem `ext4` e valide se o Docker Desktop está respondendo (`docker ps`).
2. **Sincronizar Torre de Controle (`PROMPTS_LOG.md`):** Execute `git pull --rebase --autostash` no repositório da Torre e leia as pendências da semana (`[MM-SX-EMATER-...]`).
3. **Sincronizar repositórios ativos (`emater-api` e `emater-web`):** Em cada repositório sob `~/projetos/emater`, exiba a branch atual (`git branch --show-current`), `git status -s` e rode `git pull --rebase` se a árvore estiver limpa.

### Cenário B: Windows (Notebook ASUS — Modo Leve)
1. **Não exigir Docker nem WSL2.**
2. **Sincronizar Torre de Controle (`PROMPTS_LOG.md`):** Execute `git pull --rebase --autostash` no diretório atual (`D:\GitHub\EMATER`) e leia as pendências da semana (`[MM-SX-EMATER-...]`).
3. **Atualizar referências remotas:** Se `emater-api` ou `emater-web` existirem localmente, rode apenas `git fetch --prune` para consultar branches remotas sem disparar builds.

### Resumo de Abertura (Obrigatório em ambos os cenários)
Apresente em no máximo 8 linhas: ambiente detectado (`WSL2-Ubuntu` ou `Windows-ASUS`), branches ativas, último prompt registrado no `PROMPTS_LOG.md` e próximo item pendente.
