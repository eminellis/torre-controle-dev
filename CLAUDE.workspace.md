# CLAUDE.md — Workspace EMATER (Portal Unificado EMATER Goiás — Padrão 26/11/2026)

Regras globais herdadas por `emater-api/` e `emater-web/`. Cada repositório tem um `CLAUDE.md` local apenas com o que é exclusivo da sua stack. Este guia é a definição de pronto do projeto: siga o padrão já existente (`com.emater.modules.producer` no backend, `src/pages/producers` no frontend) e, em caso de dúvida, pergunte antes de inventar um caminho novo.

## 1. Visão Geral e Arquitetura
- **Portal Unificado EMATER Goiás**, composto por dois repositórios independentes neste workspace:
  - `emater-api/`: backend (monólito modular hexagonal).
  - `emater-web/`: frontend SPA.
  - `torre-controle/`: repositório de controle (`PROMPTS_LOG.md`, workflows, `sync-torre.ps1`).
- O frontend fala direto com o Keycloak (OIDC) e com a API em `/v1/`; a API não intermedeia o login.
- Preserve contratos públicos existentes; planeje compatibilidade ou versionamento ao alterar a API.
- Siglas oficiais (CENTRER, DARE, SAPESQ, SISCONTAR, SISTEC, SISCRED) nunca são traduzidas.

## 2. Idioma
- **Inglês:** código técnico (classes, métodos, variáveis, tipos, módulos, eventos, contratos de API, tabelas, colunas, chaves técnicas).
- **Português do Brasil:** textos de tela, mensagens, rótulos, rotas públicas do frontend, comentários (explicam o *porquê*, nunca o *quê*), logs e commits.

## 3. Autenticação e Autorização (Keycloak)
- Keycloak 26.7.1, **realm `emater`**; clients `emater-web` (público, PKCE S256 via `oidc-client-ts`).
- O frontend consulta `GET /v1/auth/me` → `{ permissions, employeeId }` para RBAC; a API aplica `ActiveAccountFilter`.
- Nunca logar PII (CPF, e-mail, nome) em `INFO` nem expor em URLs (LGPD).

## 4. Git
- **Proibido sem autorização expressa:** `git push`, merge na `main` ou deploy. Exceção: o `PROMPTS_LOG.md` da `torre-controle` é enviado via `/encerrar` ou `sync-torre.ps1`.
- Trabalhe sempre em branch própria (`feat/...`, `fix/...`); para tarefas paralelas use `git worktree` em vez de trocar de branch no mesmo diretório.
- **Commits atômicos**, um assunto por commit, em português, seguindo **Conventional Commits** (`feat(escopo): ...`, `fix`, `docs`, `perf`, `build`, `chore`).

## 5. Execução de Builds, Testes e Git (Proteção de Performance WSL2)
- O código-fonte reside no filesystem nativo Linux (`ext4`) do WSL2 (`~/projetos/emater`). Nunca trabalhe em `/mnt/d`.
- **Se você estiver rodando em um shell Windows (`PowerShell`, `cmd` ou Claude Desktop no Windows) acessando via `\\wsl$`:**
  - **NUNCA** execute `./mvnw`, `mvnw.cmd`, `npm`, `npx`, `git` ou `docker` diretamente pelo Windows sobre `\\wsl$` (a ponte 9P causa lentidão extrema).
  - Encapsule todo comando de compilação, teste, Git ou Docker dentro do Linux usando:
    `wsl -d Ubuntu -e bash -lc "cd ~/projetos/emater/<subpasta> && <comando>"`
- **Se você já estiver rodando nativamente dentro do Ubuntu (WSL2):** execute os comandos diretamente no Bash, sem wrapper.

## 6. Torre de Controle (`/iniciar` e `/encerrar`)
- `/iniciar`: sincroniza a Torre (`git -C ~/projetos/emater/torre-controle pull --rebase --autostash`) e o contexto da sessão antes de ler `PROMPTS_LOG.md`.
- `/encerrar`: garante commit/push dos projetos e sincroniza a Torre antes de trocar de máquina.
- Ao concluir um prompt etiquetado `[MM-S<1..5>-<SISTEMA>-<MOD>-<NN>]` e commitar: releia `torre-controle/PROMPTS_LOG.md` imediatamente antes de editar e preencha Data (`DD/MM`), Status (`✅ Rodado (Claude)` ou `🔄 Parcial (Claude)`), Branch e Commit.
- No Windows, `sync-torre.ps1` faz o pull/commit/push da Torre (via WSL2 no trabalho; local em `D:\GitHub` no notebook ASUS). Detalhes em `torre-controle/CLAUDE.md`.

## 7. Definição de Pronto
- Backend: `./mvnw test` (ou `verify`) 100% verde. Frontend: `npm run build` e `npm test` 100% verdes.
- Corrija qualquer erro ou aviso antes de encerrar a tarefa.
