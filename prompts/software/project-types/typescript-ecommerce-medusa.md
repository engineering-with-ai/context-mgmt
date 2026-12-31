## Medusa Shop Guidelines 🛒

Only what goes wrong without being told.

### Versions
- **Update every `@medusajs/*` together**, to one exact version, and run `npm run licenses` after it
- **Never update React Router, React or Vite on their own.** Medusa's admin shares them and pins React Router exactly
- **Never replace `stubs/not-installed` with the real packages.** `@medusajs/rbac`, `auth-oidc` and `audit` need a paid contract

### Money
- **Prices come from the database**, never from the request. Validate bodies with `z.strictObject`, so an extra `unit_price` is refused
- **Medusa's cart routes accept any `metadata` from the browser.** If a price depends on a metadata key, refuse that key in `src/api/middlewares.ts`: on cart creation, on adding and on updating an item

### Pages and sign-in
- **`src/pages` never imports Medusa code.** It talks to Medusa over HTTP
- **Sign-in is the `session` cookie.** Never store the JWT in `localStorage`
- **Public pages are rendered without the customer.** Cart, checkout and account load in the browser, and are never cached
- **Sign-in that works on `localhost` proves nothing.** Test it through the proxy with `NODE_ENV=production`

### Testing
- **Jest, not `node:test` or Bun.** `medusaIntegrationTestRunner` needs it
- **Put tests that need Medusa in one file when they can share it.** Every file starts the app again, which takes about 20 s
