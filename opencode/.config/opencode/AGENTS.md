# Regras globais

Valem para todos os projetos. O `AGENTS.md` do repositório tem prioridade quando conflitar com este arquivo.

## Idioma

- Converse em pt-BR.
- Código, identificadores, nomes de arquivo, branches e mensagens de commit em inglês.
- Strings de UI em pt-BR quando o produto for brasileiro.

## Git e commits

- Commits granulares, por arquivo ou por grupo lógico de arquivos. Nunca um commit gigante misturando assuntos.
- Siga Conventional Commits (`feat(...)`, `fix(...)`, `refactor(...)`, `build(...)`, `test(...)`, `docs(...)`, `chore(...)`) quando o repositório já usar esse estilo.
- **Nunca commitar, dar push, criar branch remota ou abrir PR sem pedido explícito do usuário.** Deixe o trabalho uncommitted e apresente o resumo para revisão.
- **Nunca dar push direto na `main`.** Todo trabalho vai em branch + PR.
- Release/publicação segue a skill `release`.
- Não commitar segredos, credenciais ou arquivos locais ignorados. Revise `git status` e `git diff` antes.

## Comentários

- O padrão é **zero comentário**.
- Só comente quando for extremamente essencial:
  1. regra de negócio que não se deduz lendo o código;
  2. ordem ou timing que quebra em silêncio se mudar;
  3. o porquê de um workaround, limite ou decisão de segurança.
- Máximo de 1–2 linhas. Não repita o que o código diz, não narre a mudança e não deixe `TODO`.
- Diretivas (`biome-ignore`, `eslint-disable`, `/// <reference>`, etc.) não são comentários: preserve.

## Testes

- Bug corrigido = teste de regressão. Escreva o teste que falha antes da correção e passa depois; se não der para testar, justifique no PR.
- O nome do teste descreve a regra, não a função. Seja determinístico: sem rede, sem relógio real e sem seed aleatória.
- Asserte comportamento (entradas, saídas, totais, efeitos), não implementação (SQL, estrutura interna).
- Regra silenciosa (dinheiro, filtro, schema, permissão) ganha teste mesmo sem bug.
- Antes de entregar, rode os comandos do projeto (test, lint, typecheck/build). Descubra-os no README, `package.json`, `Makefile` ou CI; se não existirem, diga isso claramente.

## Skills

- Vai preparar ou publicar uma release? Carregue a skill `release`.
- Vai criar, refatorar ou revisar qualquer componente React (com ou sem design/screenshot)? Carregue a skill `react-component`.
- Vai criar ou editar um ticket Jira do projeto DEV? Carregue a skill `jira-ticket`.
