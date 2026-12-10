import { defineConfig, devices } from "@playwright/test";
import { apiUrl, keycloakIssuer, webPort, webUrl } from "./tests/stack.ts";

// The whole system, as people use it: the web from ../web as a production build, the API from
// ../api working its jobs, PostGIS, Keycloak and Mailpit. Nothing is mocked. The tests share
// one database, so they run one at a time, in order.
export default defineConfig({
  testDir: "tests",
  workers: 1,
  fullyParallel: false,
  forbidOnly: !!process.env.CI,
  retries: 0,
  timeout: 120_000,
  expect: { timeout: 15_000 },
  reporter: process.env.CI ? [["github"], ["html", { open: "never" }]] : "list",
  use: {
    baseURL: webUrl,
    locale: "en-GB",
    trace: "retain-on-failure",
  },
  projects: [{ name: "chromium", use: { ...devices["Desktop Chrome"] } }],
  webServer: [
    {
      command: "./scripts/start-api.sh",
      url: `${apiUrl}/health`,
      // Pulling and starting the images, then building and migrating the API.
      timeout: 600_000,
      // The script stops the API, then removes the services.
      gracefulShutdown: { signal: "SIGTERM", timeout: 60_000 },
      reuseExistingServer: !process.env.CI,
    },
    {
      command: `node_modules/.bin/next build && node_modules/.bin/next start --port ${webPort}`,
      cwd: "../web",
      url: webUrl,
      env: {
        API_URL: apiUrl,
        NEXT_PUBLIC_API_URL: apiUrl,
        AUTH_URL: webUrl,
        AUTH_SECRET: "system-tests-only-not-a-real-secret",
        AUTH_KEYCLOAK_ID: "phenomena-atlas-web",
        AUTH_KEYCLOAK_ISSUER: keycloakIssuer,
        // A blank basemap, so no tile server is needed; and the map exposed to the tests.
        NEXT_PUBLIC_MAP_STYLE_URL: "",
        NEXT_PUBLIC_E2E: "true",
      },
      timeout: 300_000,
      reuseExistingServer: !process.env.CI,
    },
  ],
});
