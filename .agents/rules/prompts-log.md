---
trigger: always_on
---

# Sincronização com PROMPTS_LOG.md

- Sempre que o usuário iniciar uma tarefa com etiqueta `[MM-S<1..5>-<MOD>-<NN>]` ou solicitar o próximo passo de um módulo (Fundo Rotativo, CENTRER, Recepção, Pesquisa, Informativos), leia `~/projetos/emater/torre-controle/PROMPTS_LOG.md` antes de alterar qualquer arquivo.
- Ao concluir a execução e realizar o commit na branch/worktree correspondente, **releia `~/projetos/emater/torre-controle/PROMPTS_LOG.md` imediatamente antes de salvar** para não sobrescrever atualizações feitas pelo Claude Code em paralelo.
- Atualize a linha correspondente com:
  - **Data:** `DD/MM`
  - **Status:** `✅ Rodado (AG)` ou `🔄 Parcial (AG)`
  - **Branch / Commit:** `<branch-atual> (<hash-curto>)`