# System tests

The whole of Phenomena Atlas, as people use it: the web from `../web` as a production build,
the API from `../api` working its jobs, PostGIS, Keycloak and Mailpit. Nothing is mocked. The
specs follow the acceptance criteria of the SPMP (6.4); the Master Test Plan in
`docs/software engineering/` says where they fit among the other test levels.

They need the workspace layout of `scripts/bootstrap.sh`, Docker, Node (see `.node-version`)
and Bun, and the components' dependencies installed (`bun install` in `api/` and `web/`).

```
bun install
bunx playwright install chromium   # once
bun run test                       # starts everything, runs the specs, removes everything
KEEP_STACK=1 bun run test          # keeps the services and their data afterwards
docker compose down --volumes      # removes a kept stack
```

Everything runs on ports of its own, so a development stack can run beside it:

| Part | Port |
|---|---|
| Web | 3300 |
| API | 8300 |
| PostGIS | 5532 |
| Keycloak | 8290 |
| Mailpit (web, SMTP) | 8225, 1225 |

- `scripts/start-api.sh` starts the services in `compose.yaml`, builds and migrates the API,
  loads the three test regions of `scripts/seed.sql`, gives the staff in `tests/stack.ts` their
  roles and starts the API. Playwright runs it, and stops it at the end.
- `scripts/realm.ts` writes the realm Keycloak imports: the API's development realm with the
  web client on :3300 and the staff. Citizens sign up in the tests, through Keycloak's own form
  and the verification mail.
- The web is built in `../web/.next` with this stack's addresses, replacing a build that was
  there; run `bun run build` in `web/` again before `bun run start` there.
- The specs run in order and build on each other, so they share one database.

CI runs them in `.github/workflows/system-tests.yml` against the components' `develop` branch
(`main` for `main`), on every pull request, every push and every day.
