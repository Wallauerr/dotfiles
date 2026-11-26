# Releases e auto-update

Guia genérico para publicar uma versão e liberar a atualização automática. Adapte os comandos e caminhos ao projeto.

## Pré-requisitos

- Estar na `main` atualizada e com o CI verde.
- Ter permissão de escrita no repositório.
- `gh` autenticado (`gh auth status`) se for operar pelo terminal.

## Passo a passo

### 1. Suba a versão

Use o package manager do projeto. Exemplo com npm:

```bash
npm version patch --no-git-tag-version   # ou minor/major
```

Isso altera `package.json` e o lockfile. A versão precisa ser maior que a última publicada e igual à tag.

### 2. Commite em uma branch e abra o PR

```bash
git switch -c build/release-X.Y.Z
git add package.json package-lock.json
git commit -m "build: release X.Y.Z"
git push -u origin build/release-X.Y.Z
gh pr create --title "build: release X.Y.Z" --body "Bump da versão para X.Y.Z."
```

Faça o merge do PR na `main`. Nunca dê push direto na `main`, nem para o bump.

### 3. Crie e envie a tag

Depois do merge:

```bash
git switch main
git pull
git tag vX.Y.Z
git push origin vX.Y.Z
```

O push normal na `main` roda só o CI. O workflow de release deve disparar apenas em tag `v*`.

### 4. Acompanhe o workflow

```bash
gh run watch
```

O workflow normalmente:

1. valida se `v${package.version}` é igual à tag;
2. roda check/lint/test;
3. builda e empacota;
4. cria o **release draft** com o template de notas;
5. sobe instalador, `.blockmap` e `latest.yml`.

Se a validação de versão falhar, corrija o `package.json`, refaça o commit e mova a tag.

### 4b. Quem acompanha o CI

Não peça para o agente ficar aguardando o workflow, fazendo polling de checks ou de runs: isso consome tokens e tempo sem necessidade. O acompanhamento é humano:

- **Após o merge do PR:** avise “merge feito” para o agente criar e enviar a tag.
- **Durante o workflow:** acompanhe no GitHub (Actions) ou com `gh run watch` no seu terminal.
- **Se falhar:** envie o link ou o resumo do erro; o agente corrige e orienta refazer/mover a tag se precisar.
- **Se passar:** avise “workflow ok” para o agente ajudar a revisar/preencher as notas do draft antes da publicação.

### 5. Escreva as notas no draft

Abra o draft no GitHub e preencha o corpo seguindo o template:

```markdown
## Novidades
- Item novo 1
- Item novo 2

## Melhorias
- Melhoria 1

## Correções
- Correção 1

## Removido
- Item removido 1
```

Regras do formato (ajuste ao parser do projeto):

- Títulos reconhecidos: **Novidades**, **Melhorias**, **Correções** e **Removido** (variações de caixa/acento e `#`, `##`, `###`).
- Use `-`, `*` ou `+` para os itens.
- Sem título, os itens caem em **Novidades**.
- Markdown inline pode ser removido na exibição (`**negrito**`, `[link](url)`, `` `código` ``).
- Seções vazias podem ser omitidas.

### 6. Teste o instalador

Baixe o artefato do draft e instale em uma máquina de teste. Confira se o app abre na versão nova e se o fluxo principal funciona.

### 7. Publique o draft

Pela interface do GitHub ou pelo terminal:

```bash
gh release edit vX.Y.Z --draft=false
```

Só depois de publicar o auto-update enxerga a versão.

### 8. Valide o auto-update

Em uma máquina com a versão anterior:

1. Abra o app.
2. Deve aparecer o aviso de nova versão com a ação **Baixar**.
3. Clique em **Baixar** e depois em **Reiniciar e atualizar**.
4. O app deve reiniciar na versão nova e, se houver, mostrar o modal de novidades na primeira abertura.

## Checklist rápido

- [ ] `package.json` com a versão nova
- [ ] PR `build/release-X.Y.Z` com o commit `build: release X.Y.Z` mergeado
- [ ] tag `vX.Y.Z` enviada
- [ ] workflow de release verde
- [ ] notas preenchidas no draft
- [ ] instalador testado
- [ ] draft publicado
- [ ] auto-update validado na versão anterior

## Problemas comuns

- **Workflow falhou em “Check version matches tag”**: a tag não bate com o `package.json`. Corrija a versão, refaça o commit e mova a tag (`git tag -f vX.Y.Z` + `git push -f origin vX.Y.Z`).
- **O app não vê a atualização**: o release ainda está em draft ou o `latest.yml` não foi publicado. Publique o draft.
- **Card de novidades vazio**: sem internet e sem cache, o card fica vazio. As notas voltam na próxima consulta online.
- **Rate limit da API do GitHub**: a API pública permite 60 requisições por hora por IP. Mantenha cache no processo principal e evite polling.

## Como o app lê as notas

O padrão usado nos projetos Electron:

- o processo principal consulta a API de releases do GitHub (só publicadas);
- um parser converte o corpo Markdown em seções;
- o renderer mostra as notas e mantém cache local para funcionar offline.

Adapte os caminhos e nomes de arquivo ao projeto. O importante é: **o app lê o release publicado, não o draft**.

## Exemplo real (sales-dashboard)

- Repo: `Wallauerr/sales-dashboard`
- Bump: `npm version patch --no-git-tag-version`
- Branch/PR: `build/release-X.Y.Z` com commit `build: release X.Y.Z`
- Workflow: `.github/workflows/release.yml`, dispara em tag `v*`
- Build: `pnpm check:ci`, `pnpm test`, `pnpm release:win`
- Artefato: `Sulmag-Dashboard-Setup-${version}.${ext}`
- Notas lidas por `src/main/releases/notes.ts` + `src/shared/releases.ts`
