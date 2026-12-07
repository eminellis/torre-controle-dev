---
description: Sincroniza Torre de Controle, atualiza branches ativas dos repositórios e lista próximos prompts
---

1. Execute `powershell -ExecutionPolicy Bypass -File D:\GitHub\sync-torre.ps1 -Message "chore(log): sync iniciar sessao"`.
2. Leia `D:\GitHub\PROMPTS_LOG.md` para identificar os sistemas e branches em andamento (`🔄 Parcial` ou último `✅ Rodado`).
3. Para cada repositório Git localizado dentro de `D:\GitHub` (até 2 níveis de profundidade, ex.: `EMATER\emater-api`, `EMATER\emater-web`, `MineliS`):
   - Verifique a branch atual (`git branch --show-current`) e se o working tree está limpo (`git status --short`).
   - Se estiver limpo e possuir upstream configurado, rode `git pull --rebase` para trazer os commits feitos na outra máquina (Desktop ou Notebook Asus). Se houver alterações locais não commitadas, apenas avise sem sobrescrever.
4. Apresente um resumo direto contendo:
   - Último prompt concluído (com máquina/agente e hash);
   - Status de sincronização das branches dos sistemas;
   - Próximos itens `⏳ Pendente` ou `🔄 Parcial` agrupados por Sistema.