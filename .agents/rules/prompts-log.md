---
trigger: always_on
---

# Torre de Controle Global (PROMPTS_LOG.md)

- Aplica-se a **todos os sistemas** dentro de `D:\GitHub` (EMATER, MineliS e futuros projetos).
- Antes de executar qualquer prompt etiquetado `[MM-S[1..5]-SISTEMA-MOD-NN]` ou consultar pendências, execute `powershell -ExecutionPolicy Bypass -File D:\GitHub\sync-torre.ps1` e leia `D:\GitHub\PROMPTS_LOG.md`.
- Ao concluir a execução e commitar no repositório do sistema alvo, **releia `D:\GitHub\PROMPTS_LOG.md`**, preencha Data (`DD/MM`), Status (`✅ Rodado (AG)` ou `🔄 Parcial (AG)`), Branch e Commit curto, e execute:
  `powershell -ExecutionPolicy Bypass -File D:\GitHub\sync-torre.ps1 -Message "chore(log): atualiza <ID> via AG"`