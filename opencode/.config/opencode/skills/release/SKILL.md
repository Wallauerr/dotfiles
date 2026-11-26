---
name: release
description: Publicação de versão e auto-update. Use when preparando ou publicando uma release, subindo versão, criando branch e PR de bump, criando tag vX.Y.Z, escrevendo notas do draft ou validando auto-update.
---

# Release

Fluxo canônico:

```text
versão no package.json em branch → PR → merge → tag vX.Y.Z → workflow → draft → notas → instalador testado → publicar → validar auto-update
```

## Regras

- **Nunca dar push direto na `main`.** O bump vai em `build/release-X.Y.Z` + PR.
- Só crie e envie a tag **depois** do merge do PR.
- A tag precisa ser `v` + a versão exata do `package.json`.
- Não fique em `gh run watch` nem fazendo polling de CI. O humano acompanha o workflow e avisa quando terminar ou falhar.
- As notas do draft devem estar preenchidas **antes** de publicar. Na maioria dos apps de auto-update, o cliente só lê releases publicadas.
- Nunca publique sem testar o instalador.
- Adapte os comandos ao projeto: package manager (`pnpm`/`npm`/`yarn`), workflow real e nome do artefato.

Leia `references/releases.md` para o passo a passo completo, template de notas, checklist e problemas comuns.
