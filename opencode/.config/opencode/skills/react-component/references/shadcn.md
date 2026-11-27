# Padrão shadcn/Radix

Referência para projetos React + Tailwind CSS v4 + shadcn/ui. Use `export function` inline, `ComponentProps` e `cn`.

## Stack

- **React 19** (sem `forwardRef`)
- **TypeScript** strict
- **Tailwind CSS v4** com `@theme inline` e CSS variables
- **shadcn/ui** (`components/ui/*`) — primitivas headless via Radix + wrappers com `data-slot`
- **class-variance-authority** (`cva`) para variantes
- **`cn()`** (`tailwind-merge` + `clsx`) para merge de classes
- **Lucide React** para ícones
- **Gráficos**: use o componente **shadcn `ui/chart`** (`ChartContainer`, `ChartTooltip`, `ChartLegend`, `ChartStyle` / `chartConfig`). Nunca use Recharts cru nem SVG à mão quando o wrapper existir.

## Nomenclatura

- Arquivos: lowercase com hífens → `user-card.tsx`, `use-modal.ts`
- Sempre **named exports**, nunca default export
- Não criar barrel files (`index.ts`) para pastas internas

## Estrutura de componente

```tsx
import { Slot } from "@radix-ui/react-slot";
import { cva, type VariantProps } from "class-variance-authority";
import type { ComponentProps } from "react";

import { cn } from "@/lib/utils";

export const buttonVariants = cva(
  "inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-md text-sm font-medium transition-all [&_svg]:pointer-events-none [&_svg:not([class*='size-'])]:size-4 outline-none focus-visible:border-ring focus-visible:ring-ring/50 focus-visible:ring-[3px] disabled:pointer-events-none disabled:opacity-50",
  {
    variants: {
      variant: {
        default: "bg-primary text-primary-foreground shadow-xs hover:bg-primary/90",
        destructive: "bg-destructive text-white shadow-xs hover:bg-destructive/90",
        outline: "border bg-background shadow-xs hover:bg-accent hover:text-accent-foreground",
        secondary: "bg-secondary text-secondary-foreground shadow-xs hover:bg-secondary/80",
        ghost: "hover:bg-accent hover:text-accent-foreground",
        link: "text-primary underline-offset-4 hover:underline",
      },
      size: {
        default: "h-9 px-4 py-2 has-[>svg]:px-3",
        sm: "h-8 rounded-md gap-1.5 px-3 has-[>svg]:px-2.5",
        lg: "h-10 rounded-md px-6 has-[>svg]:px-4",
        icon: "size-9",
      },
    },
    defaultVariants: { variant: "default", size: "default" },
  },
);

export interface ButtonProps
  extends ComponentProps<"button">,
    VariantProps<typeof buttonVariants> {
  asChild?: boolean;
}

export function Button({
  className,
  variant,
  size,
  asChild = false,
  ...props
}: ButtonProps) {
  const Comp = asChild ? Slot : "button";

  return (
    <Comp
      data-slot="button"
      className={cn(buttonVariants({ variant, size, className }))}
      {...props}
    />
  );
}
```

## Compound components

```tsx
import type { ComponentProps } from "react";

import { cn } from "@/lib/utils";

export interface CardProps extends ComponentProps<"div"> {}

export function Card({ className, ...props }: CardProps) {
  return (
    <div
      data-slot="card"
      className={cn("bg-card text-card-foreground flex flex-col gap-6 rounded-xl border py-6 shadow-sm", className)}
      {...props}
    />
  );
}

export function CardHeader({ className, ...props }: ComponentProps<"div">) {
  return <div data-slot="card-header" className={cn("grid auto-rows-min items-start gap-1.5 px-6", className)} {...props} />;
}

export function CardTitle({ className, ...props }: ComponentProps<"div">) {
  return <div data-slot="card-title" className={cn("text-lg leading-none font-semibold", className)} {...props} />;
}

export function CardContent({ className, ...props }: ComponentProps<"div">) {
  return <div data-slot="card-content" className={cn("px-6", className)} {...props} />;
}
```

## Cores

Use sempre as CSS variables do tema. Nunca hardcode cores.

```text
bg-background, bg-card, bg-popover                  → fundos
bg-primary, bg-secondary, bg-muted, bg-accent       → ações/estados
bg-destructive                                      → erros/danger

text-foreground                                     → texto principal
text-muted-foreground                               → texto secundário/desabilitado
text-primary-foreground / text-secondary-foreground
text-accent-foreground / text-card-foreground

border-border, border-input                         → bordas padrão
border-primary, border-destructive                  → bordas de destaque

ring-ring                                           → focus ring
chart-1 … chart-5                                   → cores de dados
```

Para dados programáticos de SVG, resolva a cor com o helper do projeto (ex.: `chartColor(n)` retornando `var(--chart-N)`). Em componentes passados por `chartConfig`/`ChartStyle`, use `var(--chart-N)`.

## TypeScript

```tsx
// Estender ComponentProps + VariantProps
export interface ButtonProps
  extends ComponentProps<"button">,
    VariantProps<typeof buttonVariants> {}

// Import type para tipos
import type { ComponentProps } from "react";
import type { VariantProps } from "class-variance-authority";

// Não usar React.FC nem any
```

## Padrões importantes

```tsx
// Sempre usar cn()
className={cn("classes-base", className)}

// Sempre usar data-slot
<div data-slot="card">

// Estados com data-attributes
data-disabled={disabled ? "" : undefined}
className="data-[disabled]:opacity-50 data-[selected]:bg-primary"

// Focus visible
"focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring"

// Ícones com tamanho
<Check className="size-4" />
"[&_svg]:size-4" // em variantes

// Botões de ícone precisam de aria-label
<button aria-label="Fechar"><X className="size-4" /></button>

// Composição de primitivas com asChild
<Button asChild><a href="/...">...</a></Button>

// Props spread no final
{...props}
```

## Radix / shadcn

Trate todos como **primitivas headless do Radix**: use `asChild` para composição, `Portal`/`Content` para posicionamento e estados via `data-*`. Reuse o que já existe em `components/ui/*` antes de criar.

```tsx
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from "@/components/ui/dialog";
import { Tabs, TabsList, TabsTrigger, TabsContent } from "@/components/ui/tabs";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuTrigger } from "@/components/ui/dropdown-menu";
import { ChartContainer, ChartTooltip, ChartTooltipContent, ChartLegend, ChartLegendContent } from "@/components/ui/chart";
```

## Checklist

- [ ] Arquivo lowercase com hífens
- [ ] `export function` inline
- [ ] `export function` principal no início; helpers `function` abaixo; `const`/valores auxiliares acima
- [ ] `export interface XProps extends ComponentProps<"elemento">` + `VariantProps`
- [ ] Variantes com `cva()`, classes com `cn()`
- [ ] `data-slot` para identificação
- [ ] Estados via `data-[state]:`
- [ ] Cores do tema (nunca hardcoded) — `bg-*`, `text-*`, `chart-1..5`
- [ ] Gráficos via `ui/chart` (`ChartContainer`/`chartConfig`), não Recharts cru
- [ ] Focus visible em interativos
- [ ] `aria-label` em botões de ícone
- [ ] `{...props}` no final
- [ ] Componentes existentes reaproveitados antes de criar novos
