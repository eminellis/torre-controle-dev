# Torre de Controle Global — D:\GitHub

## Sincronização e Rastreio (`PROMPTS_LOG.md`)
- Aplica-se a **todos os projetos** dentro de `D:\GitHub` (EMATER, MineliS e futuros projetos).
- Antes de ler `D:\GitHub\PROMPTS_LOG.md`, rode `powershell -ExecutionPolicy Bypass -File D:\GitHub\sync-torre.ps1` para puxar alterações vindas do Notebook Asus ou do Antigravity.
- Ao finalizar qualquer prompt etiquetado `[MM-S[1..5]-SISTEMA-MOD-NN]` e commitar no repositório do projeto:
  1. Releia `D:\GitHub\PROMPTS_LOG.md` imediatamente antes de editar.
  2. Preencha Data (`DD/MM`), Status (`✅ Rodado (Claude)` ou `🔄 Parcial (Claude)`), Branch (`git branch --show-current`) e Commit (`git rev-parse --short HEAD`).
  3. Execute `powershell -ExecutionPolicy Bypass -File D:\GitHub\sync-torre.ps1 -Message "chore(log): atualiza <ID> via Claude"` para enviar ao GitHub.