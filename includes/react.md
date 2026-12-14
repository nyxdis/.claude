# React/TypeScript Environment Standards

Follow the conventions a project already has. The standards below apply where it has none, and to projects you set up.

## Specialist Agents
Specialists for React/TypeScript work, when a piece is worth delegating (see "Planner and coders" in CLAUDE.md):

| Agent | Category | Use For |
|-------|----------|---------|
| `react-specialist` | 02-language-specialists | React patterns, hooks, state management |
| `typescript-pro` | 02-language-specialists | TypeScript types, generics, strict mode |
| `frontend-developer` | 01-core-development | Component architecture, UI implementation |
| `ui-designer` | 01-core-development | Design systems, styling, accessibility |
| `nextjs-developer` | 02-language-specialists | Next.js apps, SSR, API routes |

## Runtime & Package Management
- **Node.js**: current LTS; 24 is the minimum for new projects (check with version discovery before pinning)
- **Package manager**: pnpm 11+ (NOT npm or yarn)
- **TypeScript**: 5.9+ with strict mode
- **New project**: `pnpm create vite@latest my-app --template react-ts`
- **Scripts**: `pnpm dev`, `pnpm build`, `pnpm test`, `pnpm lint`

## TypeScript Configuration (v5.9+, Strict)
```json
// tsconfig.json
{
  "compilerOptions": {
    "target": "ES2024",
    "lib": ["ES2024", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "noEmit": true,
    "jsx": "react-jsx",

    // Strict type checking
    "strict": true,
    "noUncheckedIndexedAccess": true,
    "noImplicitReturns": true,
    "noFallthroughCasesInSwitch": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "exactOptionalPropertyTypes": true,
    "noPropertyAccessFromIndexSignature": true,

    // Module resolution
    "baseUrl": ".",
    "paths": {
      "@/*": ["./src/*"]
    }
  },
  "include": ["src"],
  "exclude": ["node_modules"]
}
```

## ESLint Configuration (v9+, Flat Config)
```javascript
// eslint.config.js (flat config - default in ESLint 9+)
import js from '@eslint/js';
import tseslint from 'typescript-eslint';
import react from 'eslint-plugin-react';
import reactHooks from 'eslint-plugin-react-hooks';
import reactRefresh from 'eslint-plugin-react-refresh';

export default tseslint.config(
  js.configs.recommended,
  ...tseslint.configs.strictTypeChecked,
  ...tseslint.configs.stylisticTypeChecked,
  {
    languageOptions: {
      parserOptions: {
        project: true,
        tsconfigRootDir: import.meta.dirname,
      },
    },
    plugins: {
      react,
      'react-hooks': reactHooks,
      'react-refresh': reactRefresh,
    },
    rules: {
      ...reactHooks.configs.recommended.rules,
      'react-refresh/only-export-components': 'warn',
      '@typescript-eslint/no-unused-vars': ['error', { argsIgnorePattern: '^_' }],
    },
  }
);
```

## State Management: TanStack Query (v5.90+)

Server state goes through TanStack Query, with one client in `src/lib/query-client.ts`:

```typescript
export const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      staleTime: 1000 * 60 * 5, // 5 minutes
      gcTime: 1000 * 60 * 30,   // 30 minutes
      retry: 1,
      refetchOnWindowFocus: false,
    },
  },
});
```

- Wrap each query and mutation in a custom hook (`useUser(userId)`, `useUpdateUser()`).
- Query keys are arrays starting with the resource name: `['user', userId]`.
- A mutation invalidates the keys it affects in `onSuccess`.

## Styling: Tailwind CSS (v4.0+)

Tailwind v4 is configured in CSS (`src/index.css`), with the theme as CSS variables:

```css
@import "tailwindcss";

@theme {
  --color-brand: #3b82f6;
  --font-display: "Inter", sans-serif;
}
```

Combine conditional classes with a `cn()` helper in `src/lib/utils.ts`:

```ts
export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}
```

## Testing: Vitest (v4.0+) + React Testing Library + Playwright (v1.57+)

### Vitest Configuration
```typescript
// vitest.config.ts
import { defineConfig } from 'vitest/config';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  test: {
    environment: 'jsdom',
    globals: true,
    setupFiles: './src/test/setup.ts',
    browser: {
      enabled: false, // Stable Browser Mode available in v4.0+
      provider: 'playwright',
    },
    coverage: {
      provider: 'v8',
      reporter: ['text', 'html'],
      exclude: ['node_modules/', 'src/test/'],
      thresholds: { lines: 80, branches: 75 },
    },
  },
});
```

`src/test/setup.ts` imports `@testing-library/jest-dom/vitest` and calls `cleanup()` in `afterEach`.

Component tests sit next to the component (`Button.test.tsx`), find elements by role and accessible name, and drive them with `userEvent.setup()`.

### Playwright E2E Configuration (v1.57+)
```typescript
// playwright.config.ts
import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  testDir: './e2e',
  fullyParallel: true,
  forbidOnly: !!process.env.CI,
  retries: process.env.CI ? 2 : 0,
  workers: process.env.CI ? 1 : undefined,
  reporter: 'html',
  use: {
    baseURL: 'http://localhost:5173',
    trace: 'on-first-retry',
  },
  projects: [
    { name: 'chromium', use: { ...devices['Desktop Chrome'] } },
    { name: 'firefox', use: { ...devices['Desktop Firefox'] } },
  ],
  webServer: {
    command: 'pnpm dev',
    url: 'http://localhost:5173',
    reuseExistingServer: !process.env.CI,
  },
});
```

## Project Structure
```
project-root/
├── index.html
├── package.json
├── pnpm-lock.yaml
├── tsconfig.json
├── vite.config.ts
├── vitest.config.ts
├── playwright.config.ts
├── eslint.config.js
├── public/
├── e2e/                      # Playwright tests
│   └── home.spec.ts
└── src/
    ├── main.tsx              # Entry point
    ├── App.tsx
    ├── index.css             # Tailwind imports
    ├── vite-env.d.ts
    ├── components/           # Shared UI components
    │   ├── ui/               # Primitive components
    │   └── Button/
    │       ├── Button.tsx
    │       ├── Button.test.tsx
    │       └── index.ts
    ├── features/             # Feature-based modules
    │   └── auth/
    │       ├── components/
    │       ├── hooks/
    │       ├── api.ts
    │       └── types.ts
    ├── hooks/                # Shared hooks
    ├── lib/                  # Utilities, clients
    │   ├── query-client.ts
    │   └── utils.ts
    ├── pages/                # Route components
    └── test/
        └── setup.ts
```

## Component Patterns

- Function components with named exports and a typed `<Name>Props` interface; defaults go in the parameter destructuring.
- Variants and sizes are string-literal union props, mapped to classes and combined with `cn()`.
- Shared stateful logic goes into a `use...` hook in `src/hooks/` (feature-specific ones in the feature's `hooks/`).
- Loading and error states: `Suspense` inside an `ErrorBoundary` (`react-error-boundary`), with `useSuspenseQuery` in the component that reads the data.
- Each component folder has an `index.ts` that re-exports the component and its props type, so imports read `@/components/Button`.
