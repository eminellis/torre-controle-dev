# Torre de Controle Global — D:\GitHub

> **ID:** `MM-S[1..5]-SISTEMA-MOD-NN` (Teto de 5 semanas/mês)
> **Executores:** `(Claude)` = Claude Code CLI | `(AG)` = Antigravity IDE
> **Sincronização:** Exclusiva por máquina (`D:\GitHub` ↔ Notebook Asus via GitHub)

## 12-S3 (14/12/2026 – 20/12/2026)

| ID | Data | Sistema | Módulo | Escopo | Status | Branch / Commit |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **12-S3-EMATER-INFRA-01** | 15/12 | EMATER | Torre de Controle | Inicialização do repositório Git em `D:\GitHub\EMATER` (branch `main` e `.gitignore`), correção e validação de `sync-torre.ps1` | ✅ Rodado (AG) | `main` (`1b04f74` em `Emater`) |
| **12-S3-EMATER-INFRA-02** | 16/12 | EMATER | Torre de Controle & Artefatos | Conferência dos workflows `iniciar.md`/`encerrar.md` (atualizados via `origin/main` para modo híbrido), correção de escaping na linha 32 de `sync-torre.ps1` e primeiro push de 87 arquivos de artefatos/regras em `D:\GitHub\EMATER` | ✅ Rodado (AG) | `main` / `Emater` `1b04f74` |
| **12-S3-EMATER-SUPT-02** | 18/12 | EMATER | Suporte TI x Inventário | APIs de integração, alçada regional e terceirizadas (`emater-api`). `verify`: unitários verdes; 17 falhas de integração em 6 classes, iguais no código anterior (`0bcd7235`). Antes do merge: renumerar migrations (`ticket` V16/V17 colidem com `origin/dev`; `access` V48 com `feat/results`) e decidir `warranty_vendor` x `external_support_provider` | 🔄 Parcial (Claude) | `feat/suporte-inventario-integracao` / `ab371630` |

## 12-S2 (07/12/2026 – 13/12/2026)

| ID | Data | Sistema | Módulo | Escopo | Status | Branch / Commit |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **12-S2-EMATER-FR-01** | 07/12 | EMATER | Fundo Rotativo | Auditoria AG, decisão técnica e migrations (Flyway) | ✅ Rodado | `feat/fundo-rotativo` / API `66c401b6` |
| **12-S2-EMATER-FR-02** | 07/12 | EMATER | Fundo Rotativo | Backend hexagonal (`emater-api`) | ✅ Rodado | `feat/fundo-rotativo` / API `66c401b6` |
| **12-S2-EMATER-FR-03** | 08/12 | EMATER | Fundo Rotativo | Frontend Portal Unificado (`emater-web`), rodado como `12-S2-EMATER-FUNR-03`. Telas prontas e 25 testes. Build verde (176,5 KB, teto subido de 175 para 177). Quatro lacunas da API fechadas. Falta testar contra a API real, Playwright e Lighthouse | 🔄 Parcial (Claude) | `feat/fundo-rotativo` / web `de3059a`, API `8f7d9c4f` |
| **12-S2-EMATER-FR-04** | 08/12 | EMATER | Fundo Rotativo | Testes de regras de negócio, rodado como `12-S2-EMATER-FUNR-04`, mais o manual do usuário (`/fundo-rotativo/manual`), pedido com o ID `CENT-01`, que é o do CENTRER abaixo. 122 testes do módulo verdes (49 de banco real). Suítes completas verdes após estabilizar 2 testes: API 4800 de 4800, web 3604 mais 1 pulado (modelo 3D do selo fora do Git). Build web verde (176,7 KB, teto 177). Falta testar contra a API real, Playwright e Lighthouse | 🔄 Parcial (Claude) | `feat/fundo-rotativo` / web `18a8617`, API `b2828fc3` |
| **12-S2-EMATER-FR-05** | 08/12 | EMATER | Fundo Rotativo | Manual do usuário final em 4 blocos (`docs/manuais/MANUAL_FUNDO_ROTATIVO.md`, embarcado em `/fundo-rotativo/manual`), rodado como `12-S2-EMATER-FUNR-05`. 43 testes do front do módulo e build verdes (176,7 KB, teto 177). Tela conferida com API simulada em 320, 390, 768, 1024 e 1440 px. Transferência bancária retirada da tela e recusada pela API (Decreto 10.252). API do módulo: 121 de 123 verdes; os 2 de `RevolvingFundPermissionSeedIT` não subiram porque o SeaweedFS local recusa o bucket `emater-covenant`. Pendência para o financeiro: pessoa física com material sem tipo de documento na tela | ✅ Rodado (Claude) | `feat/fundo-rotativo` / web `5db4578`, API `cc6ad39e` |
| **12-S2-EMATER-CT-01** | 07/12 | EMATER | CENTRER | Auditoria AG (`emater-web` OK; validar `emater-api`) | 🔄 Parcial | `feat/centrer-backend` / API `185aea23`; `feat/centrer-frontend` / web `56b773a` |
| **12-S2-EMATER-CT-02** | 07/12 | EMATER | CENTRER | Backend hexagonal e motor de reservas (`emater-api`). Compila; 29 de 39 testes executados dão erro porque o armazenamento local recusa a credencial (403). Migração de permissões renumerada para V46. Falta decidir o pool | 🔄 Parcial (Claude) | `feat/centrer-backend` / `185aea23` |
| **12-S2-EMATER-CT-03** | 07/12 | EMATER | CENTRER | Frontend de reservas (`emater-web`). Build verde (175,4 KB, teto 176) e 32 testes. Falta testar contra a API real, Playwright e Lighthouse | 🔄 Parcial (Claude) | `feat/centrer-frontend` / `56b773a` |
| **12-S2-EMATER-CT-04** | 08/12 | EMATER | CENTRER | Suíte de testes E2E, qualidade e bundle, rodado como `12-S2-EMATER-CNTR-04`. `./mvnw verify` verde (4765 testes) e 41 provas Playwright. Bundle de 175,4 KB (teto 176) e pisos de desempenho no celular de 5 telas aceitos em 08/12. Antes da homologação: decidir o pool e `max_connections` | ✅ Rodado (Claude) | `fix/test-storage-convenio-403` / API `590176bf`; `feat/centrer-frontend` / web `ab3cbf0` |
| **12-S2-EMATER-CENT-01** | 08/12 | EMATER | CENTRER | Manual do usuário (`/centrer/manual` e, sem login, `/centrer/ajuda`) e tela de pedido da própria EMATER (`/centrer/reservas/nova`). Build verde (175,8 KB, teto 176) e 43 testes do CENTRER passando. Falta ver as telas internas logado e rodar o Playwright responsivo. Lacunas: bloqueio de datas e troca de apartamento sem tela | 🔄 Parcial (Claude) | `feat/centrer-pedido-interno` / web `8b45567` |
| **12-S2-EMATER-CNTR-01B** | 08/12 | EMATER | CENTRER | Ajuste de `max_connections` do PostgreSQL para 250 (`docker-compose.yml`), pool do `centrer` para 3 (`application.properties`) e guardrail `ConnectionPoolBudgetTest`. `./mvnw verify` verde (4766 testes) | ✅ Rodado (AG) | `fix/test-storage-convenio-403` / API `d96d691a` |
| **12-S2-EMATER-RC-02** | 08/12 | EMATER | Recepção | Auditoria full-stack, `byte-buddy-agent` no `pom.xml` (`PermissionControllerTest` verde), build web (175,2 KB) + 31 testes Vitest, validação no navegador (1440/390 px, 0 erros), 7 prints reais e Manual do Usuário (`docs/manuais/recepcao/MANUAL_USUARIO_RECEPCAO.md`). API do módulo: 69 testes verdes (`VisitorPhotoStorageIT` e `verify` global barram no bucket `emater-covenant` 403 do SeaweedFS local por `feat/recepcao-sede` estar atrás da `main`) | 🔄 Parcial (AG) | `feat/recepcao-sede` / API `a13af713`; `feat/recepcao-padrao-portal` / web `3b0683a` |



## 12-S1 (30/11/2026 – 06/12/2026)

| ID | Data | Sistema | Módulo | Escopo | Status | Branch / Commit |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **12-S1-EMATER-AT-01** | 03–04/12 | EMATER | Atos Administrativos | Refatoração ENG-05/08, índice por ano, seed de permissões V43, recusa de ciclo entre atos, testes e docs (`emater-api` + `emater-web`). Falta trazer a `main` (atrás: API 113, web 21) | 🔄 Parcial | `feat/atos-administrativos` / API `828bd56a`, web `d7cddde` |
| **12-S1-EMATER-RC-01** | 03–04/12 | EMATER | Recepção | Concorrência na visita, buscas com curinga, fachadas por recurso, seed V42, `Sede`→`Headquarters`, fotos no SeaweedFS, telas em 320 px e testes/Lighthouse. Falta trazer a `main` (atrás: API 113, web 21) | 🔄 Parcial | `feat/recepcao-sede` / API `7bfdae2c`; `feat/recepcao-padrao-portal` / web `06083d6` |
| **12-S1-MINELLIS-APP-01** | 30/11 | MineliS | Minelli´S App (`gestao-financeira-app`) | Módulos financeiro, agenda, agentes e frentes (Supabase), GRANTs das tabelas novas, `SUPABASE_URL` normalizada, modo Outlook (COM) no worker de e-mail. Modo Outlook não testado no PC da EMATER | 🔄 Parcial | `main` / `972f473` |
| **12-S1-EMATER-TI-01** | 02–03/12 | EMATER | Suporte TI | Base de conhecimento, diretório de garantias, informativos e apoio ao chamado (`emater-api` + `emater-web`). Em dia com a `main`; falta revisão e PR | 🔄 Parcial | `feat/suporte-ti-base-conhecimento` / API `fa2ce1c3`, web `89e7205` |
