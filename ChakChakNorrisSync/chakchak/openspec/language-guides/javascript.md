---
name: feature-list-javascript
description: Finding the features of a JavaScript and TypeScript repository for the Feature list step.
---

# Feature list: JavaScript and TypeScript

Walk the repository from the top down with search and read. Name its features: what a user, a calling system or a test can do with this code. For each feature give a short name, one sentence and a few start files that surely belong to it. Do not place every file; the rest is placed by code links.

## Look first
- Root `package.json`: `main`, `exports`, `bin`, `scripts` and dependencies tell the kind: app, server, library, CLI or test suite.
- Workspaces (`workspaces`, `pnpm-workspace.yaml`, `nx.json`, `turbo.json`, `lerna.json`): app and service packages carry features; `ui`, `utils`, `config`, `types` packages are shared.
- Framework configs point at entries: `next.config.*`, `nuxt.config.*`, `angular.json`, `vite.config.*`, `svelte.config.*`, `app.json`, `nest-cli.json`, `serverless.yml`, `playwright.config.*`, `cypress.config.*`, `wdio.conf.*`.
- `tsconfig.json` `paths` aliases (`@/`, `~/`) tell where imports point.
- No manifest or entry (module embedded in a host app): start from `index.*` barrels, exported screens and components, and what the host registers; unresolved imports are external, skip them.
- Then the top folders (`src/`, `app/`, `pages/`, `features/`, `modules/`, `apps/`, `packages/`), then the entries.

## Where features show up
- In app code, `features/*`, `modules/*`, `domains/*`, `pages/*`, `views/*`, `screens/*` subfolders are strong candidates; `shared/`, `common/`, `core/` are not.
- File routing (Next.js, Remix, Nuxt, SvelteKit, Astro, Expo Router): `app/**/page.*`, `pages/**`, `routes/**`, `+page.svelte`; API routes `app/**/route.*`, `pages/api/**`, `server/api/**`; `'use server'` actions.
- React, Vue, Svelte SPAs: route tables (`createBrowserRouter`, `<Route>`, `createRouter({ routes })`); each routed page is an entry.
- Angular: `Routes` arrays, `loadChildren` and `loadComponent` targets, routed components, feature modules.
- React Native: navigator screens (`Stack.Screen`, `Tab.Screen`, `{ Name: Component }` screen maps), deep-link configs.
- Express, Fastify, Koa, Hono, Hapi: `app.get/post`, `router.*`, `fastify.route`, route plugins; group endpoints by resource or router file.
- NestJS: `@Controller` with `@Get/@Post`, `@Resolver`, `@MessagePattern`, `@EventPattern`, `@Cron`, `@Processor`; one domain module is one candidate.
- Other backend entries: GraphQL resolvers, tRPC routers, queue consumers, cron jobs, socket events, CLI commands (`commander`, `yargs`, `bin`).
- Serverless: handlers named in `serverless.yml`, `template.yaml`, `netlify/functions/*`, Vercel `api/*`, Firebase `functions` exports.
- Electron and browser extensions: main-process IPC handlers, `manifest.json` background and content scripts, popup and options pages.
- Library or SDK: the public `exports` and `index.*`; each public capability (client method group, component, command) is a feature from the caller's view.

## Project-specific wiring
- Key-to-target maps: `{ checkout: CheckoutScreen }`, `registry.register('x', X)`, `lazy(() => import(...))`, `import()` by name, `switch (type)` returning components.
- DI: Nest providers, `inversify`, `tsyringe`, `awilix` bindings, Angular `providers`; the container file is glue, the bound handlers are candidates.
- Plugin registries, middleware chains, command and event buses, module federation `exposes`, server-driven UI (type string from the server to a component).
- Each registered item is a candidate entry; follow the key to its target file.
- Grep for `register`, `registry`, `routes`, `handlers`, `screens`, `plugins`, `exposes`.

## Not a feature
- Helpers (`utils/`, `helpers/`), shared hooks, base classes, HOCs, app-shell providers, `main.ts` and server bootstrap, config, i18n files.
- Types, interfaces, models, DTOs, schemas (`zod`, `yup`, `class-validator`), `*.d.ts`, clients for other services.
- Generated code (`__generated__`, `*.gen.*`, GraphQL and OpenAPI codegen), `dist/`, `build/`, `.next/`, `node_modules/`.
- Mocks and fakes (`__mocks__`, `msw` handlers, fixtures), stories (`*.stories.*`), DI and module glue.
- Analytics, logging, tracing and error-reporting wrappers; design-system and UI-kit components (`components/ui/`, `Button`, `Modal`).
- Versions and flag variants of one screen (`Checkout`, `CheckoutV2`, `NewCheckout`) are one feature.

## Tests
- App repository: `*.test.*`, `*.spec.*`, `__tests__/`, `e2e/` go with the feature they test; never a feature of their own.
- Test-automation repository (Playwright, Cypress, WebdriverIO, Jest or Vitest API suites): features are what is tested — spec files and `describe` suites grouped by flow, page or API resource.
- Gherkin `.feature` files there are features; step definitions are shared.
- Page objects, API clients, fixtures, custom commands (`cypress/support/`), test data and helpers are shared, not features.

## Start files
- The route page, controller, handler or command file, plus its own logic next to it (a hook, store slice or service only it uses).
- Never a shared service, store root, API client, DI container or the root route table that lists every feature.
- Prefer files inside the feature's own folder; two to four are enough.
