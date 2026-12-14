# GitHub Actions CI/CD

## Workflows

### CI Pipeline (`ci.yml`)

Runs on:

- Pull requests to `main` or `develop`
- Pushes to `main` or `develop`
- Manual workflow dispatch

**Jobs:**

1. **Flyway Migration Test** - Run migrations against a throwaway PostgreSQL
   database built from `postgres-image`
   - Validates migration file naming convention
   - Verifies migrations are in chronological order
   - Actually executes migrations to ensure they work
2. **Repo checks** - YAML lint, Docker Compose validation, SQL lint (sqlfluff),
   secret scanning (TruffleHog), Markdown lint, workflow lint (actionlint) and
   Dockerfile scan (Trivy config), from the shared workflows in
   [GunarsK-portfolio/workflows][workflows]
3. **CI Success** - Fails if any job failed or was cancelled

### Release (`release.yml`)

Runs on a `v*` tag: publishes the tagged commit's arm64 migrations image to
ghcr.io under that tag, once the commit has a green CI run, through the shared
workflows in [GunarsK-portfolio/workflows][workflows].

[workflows]: https://github.com/GunarsK-portfolio/workflows
