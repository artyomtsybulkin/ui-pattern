# {{PROJECT_NAME}}
{{One-line purpose.}} Multi-service repo; each service may use a different language.

If `{{...}}` placeholders or `TODO` Makefile targets remain in a file you need, setup is unfinished: ask, don't guess.

## Commands (run from the repo root)
- `make lint test build SVC=api`: check one service. Omit `SVC` to check all
- `make gen`: regenerate code from `contracts/`
- `make run SVC=api`: start one service
- `make up` / `make down`: start / stop the Docker stack (needs `.env`)

## Where things are decided
- `contracts/openapi.yaml`: source of truth for the API
- `docs/architecture.md`: components and data flow
- `docs/decisions/NNNN-title.md`: why big decisions were made; add one when you make one
- `services/<name>/AGENTS.md`: rules for that service; read it before working there

## Rules
- API changes start in `contracts/`, then `make gen`. Never hand-edit `generated/`.
- Services talk only through the contract. Never import another service's code.
- Config comes from env vars. List each one in `.env.example`. No secrets in git.
- Log JSON to stdout. Add context to errors; never swallow them.
- Pin dependencies and commit lockfiles.
- Use Conventional Commits (`feat: ...`, `fix: ...`) and small PRs.

## Adding a service
Copy the closest folder in `services/`, replace the old name inside it, then update
`deploy/compose.yaml` (plus a `Dockerfile`) and `docs/architecture.md`. CI finds it automatically,
unless `.gitlab-ci.yml` has one job per service: then add a job.

## Ask first
New dependency, breaking contract change, auth or security change, new service.

## Done means
- New behavior has a test; a bug fix has a test that failed before the fix.
- `make lint test build SVC=<name>` passes for each touched service. Show the result.
- Never delete, skip or weaken a check to make it pass.
- The contract and docs match the code.
