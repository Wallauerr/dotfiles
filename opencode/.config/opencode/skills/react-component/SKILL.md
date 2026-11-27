---
name: react-component
description: Criar, refatorar ou revisar componentes React seguindo os padrões do projeto. Use when criando ou mexendo em qualquer componente React, com ou sem design, screenshot ou frame do Figma; detecta shadcn/Radix e aplica Tailwind, export function, ComponentProps e cn.
---

# Componentes React

Use esta skill para **qualquer componente React**, não só conversão de design. Se houver screenshot/Figma, use como referência visual; se não, siga o pedido e o design system do projeto.

## 1. Detectar o stack

Antes de escrever código:

1. Leia o `AGENTS.md` do projeto e os docs que ele apontar. Regra local vence.
2. Confira o `package.json`:
   - `@radix-ui/*` ou shadcn + `class-variance-authority` + `tailwind-merge`/`clsx` → padrão **shadcn** (seu default).
   - Outro design system (Base UI, MUI, Chakra, etc.) → siga os componentes e utilitários que o projeto já usa. Não imponha shadcn.
3. Reuse componentes existentes (`components/ui`, `components`, etc.) antes de criar.
4. Sem sinal claro: em projeto novo seu, assuma shadcn; em projeto de terceiro, pergunte.

## 2. Regras comuns

- React 19, sem `forwardRef`.
- TypeScript strict; sem `React.FC` e sem `any`.
- Arquivos lowercase com hífens; named exports; sem barrel files.
- **Sempre `export function` inline.** Não use `function` + `export { ... }` no final.
- **Orquestrador antes dos helpers `function`:** o `export function` principal vem no início do arquivo; helpers `function` ficam **abaixo** (function declarations são hoisted). Declarações `const`/valores (variantes `cva`, mapas, arrows) ficam **acima** do orquestrador para evitar TDZ. Assim o componente é lido antes dos detalhes.
- Props: `export interface XProps extends ComponentProps<'elemento'> {}`; com variantes, estenda também `VariantProps<typeof xVariants>`.
- Importe tipos com `import type { ComponentProps } from 'react'`.
- `data-slot` em todo componente; estados via `data-*`.
- Cores sempre do tema, nunca hardcoded.
- Focus visible em interativos; `aria-label` em botões de ícone; `{...props}` no final.
- Merge de classes: use o helper do projeto. Em shadcn, `cn` (`twMerge` + `clsx`); em projeto sem `cn`, use `twMerge` ou o helper existente.
- Ícones: Lucide ou Phosphor, conforme o projeto.
- Gráficos: se o projeto tiver wrapper (ex.: shadcn `ui/chart`), use-o; não use Recharts cru quando o wrapper existir.

## 3. shadcn (padrão)

Leia `references/shadcn.md` para o padrão completo: estrutura, `cva`, `cn`, tokens de tema, primitivas Radix e checklist.

## 4. Projeto sem shadcn

Não converta o projeto para shadcn. Detecte o design system existente e espelhe:

- componentes/primitivas já usados;
- helper de variantes (`cva`, `tv`, `styled`, etc.);
- helper de merge (`cn`, `twMerge`, `clsx`, etc.);
- tokens de cor e nomenclatura do projeto.

Se não der para inferir, pergunte antes de codar.
