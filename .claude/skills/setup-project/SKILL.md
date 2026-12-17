---
name: setup-project
description: Turn a fresh copy of this template into a real project by interviewing the user and filling in every placeholder.
disable-model-invocation: true
---
Set up this template for the user's project. Extra context from the user: $ARGUMENTS

1. Look at what is already here: existing code in `services/`, remaining `{{...}}` placeholders, and `TODO` Makefile targets.
2. Ask the user only what you cannot find out yourself: project name and purpose, which services they need, the language and framework of each, and whether they use GitHub or GitLab (check `git remote -v` first). Explain the choices in plain words and recommend one.
3. Show a short plan, including which service folders and CI files you will delete, and wait for approval.
4. Delete unused services. Remove them from `deploy/compose.yaml`, `docs/architecture.md`, and `.env.example` too.
5. For each remaining service:
   - replace every `TODO` target in its `Makefile` with the real command;
   - fill in its `AGENTS.md`, deleting lines that do not apply;
   - if there is no code yet, add the smallest app that starts, plus one real test;
   - add a `Dockerfile` if the service is in `deploy/compose.yaml`.
6. Fill in the placeholders in `README.md`, `AGENTS.md`, `contracts/openapi.yaml` and `docs/architecture.md`. Remove the "First-time setup" section from `README.md`.
7. Set up CI for the user's platform and delete the other one:
   - GitHub: keep `.github/`, delete `.gitlab-ci.yml`. Add language setup steps to `.github/workflows/ci.yml` if the project needs specific versions.
   - GitLab: keep `.gitlab-ci.yml`, delete `.github/`. Set `image:` to one that has the language and `make`. For several languages, use one job per service.
8. Run `make setup gen lint test build`. Fix failures. Never make a check pass by emptying it.
9. Search for leftover `{{` and `TODO`. Report what you ran, the results, and anything still open.
