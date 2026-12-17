# {{PROJECT_NAME}}

{{One-line description.}}

This project is built from a small template for services developed together with an AI assistant such as Claude Code. The template contains no application code. It gives you:

- a place for everything, so people and AI know where to look;
- one set of commands that works the same for every programming language;
- written rules that the AI reads by itself, so you don't repeat them in every prompt;
- automatic checks, so mistakes are caught whoever wrote the code.

## First-time setup

Delete this section when you are done.

### 1. Install the tools

| Tool | Why | Windows |
|---|---|---|
| Git | saves versions of your code | `winget install Git.Git` |
| Make | runs the project commands | `winget install ezwinports.make` |
| Docker | runs all services together; needed only for `make up` | `winget install Docker.DockerDesktop` |
| Claude Code | AI assistant; optional | [install guide](https://code.claude.com/docs/en/setup) |

You also need the language you plan to use, such as Node.js, Python or Go.

On Windows, run the commands below in Git Bash, which comes with Git. Open a new window after installing the tools.

### 2. Copy the template

```bash
git clone <template-url> my-project
cd my-project
rm -rf .git        # forget the template's history
git init -b main   # start your own
cp .env.example .env
```

### 3. Make it yours

With Claude Code: run `claude` in the project folder, then type:

```text
/setup-project An online shop. The API is in Python, the website in React.
```

Claude asks a few questions, shows a plan, and fills everything in after you agree.

By hand:

1. Delete the folders in `services/` that you don't need. Remove them from `deploy/compose.yaml` and `docs/architecture.md` too.
2. Put your code in the remaining folders.
3. In each service's `Makefile`, replace the `TODO` lines with real commands.
4. Search the project for `{{` and fill in each placeholder.
5. Add a `Dockerfile` to each service listed in `deploy/compose.yaml`.
6. Set up the automatic checks, as described in the next step.

### 4. Choose GitHub or GitLab

Both run the same checks automatically. Keep the one you use and delete the other:

| You use | Keep | Delete |
|---|---|---|
| GitHub | `.github/` | `.gitlab-ci.yml` |
| GitLab | `.gitlab-ci.yml` | `.github/` |

On GitLab, also set `image:` in `.gitlab-ci.yml` to match your language, such as `python:3.13`. If your services use different languages, follow the example in that file.

### 5. Check that it works

```bash
make setup gen lint test build
```

In a fresh copy this fails with a `TODO` message. That is intentional: a check that isn't set up yet must not look like a passing one. Once it succeeds, save your work:

```bash
git add .
git commit -m "chore: set up project"
```

## What is in each folder

```text
├── services/           Your code. One folder = one program
│   ├── api/            Server: handles requests and data
│   ├── ui/             Website that people open in a browser
│   ├── client/         Program or library that calls the API, such as a command-line tool
│   └── worker/         Background jobs, such as sending emails
├── contracts/          Description of the API that all services follow
├── docs/               How the system works and why
├── deploy/             Starts all services together in Docker
├── .github/workflows/  Runs the checks on GitHub
├── .gitlab-ci.yml      Runs the checks on GitLab
├── .claude/            Claude Code settings and the /setup-project command
├── AGENTS.md           Rules for AI assistants, and useful for people too
├── CLAUDE.md           Points Claude Code to AGENTS.md
├── Makefile            Project commands
└── .env.example        List of settings; your real values go in .env
```

Each service folder has its own `Makefile` (its commands), `AGENTS.md` (its rules) and `CLAUDE.md` (the pointer).

## Commands

Run these in the main project folder. Type `make` to see the list.

| Command | What it does |
|---|---|
| `make setup` | Installs dependencies |
| `make gen` | Generates code from `contracts/`, if you set that up |
| `make lint` | Checks code style |
| `make test` | Runs the tests |
| `make build` | Compiles or packages the code |
| `make run SVC=api` | Starts one service |
| `make up` / `make down` | Starts / stops everything in Docker |

Add `SVC=name` to work on one service: `make test SVC=api`.

## Everyday work

1. Create a branch: `git switch -c add-orders`
2. Describe the task to the AI, or write the code yourself.
3. Check it: `make lint test build`
4. Read the changes: `git diff`. Ask the AI to explain anything you don't understand.
5. Commit and open a pull request (GitLab calls it a merge request). GitHub or GitLab runs the same checks again.

If the API changes, edit `contracts/openapi.yaml` first and the code second. That way all services agree on the same API.

### Writing good prompts

Say what you want, where, and how to tell that it works.

| Instead of | Write |
|---|---|
| "Add orders" | "Add `GET /orders` to `services/api`. Return the newest 20. Update the contract and add tests, including one for an empty list." |
| "Fix login" | "Login fails when the email has capital letters. Write a test that shows the bug, then fix it." |
| "Make it better" | "Split `orders.py` into smaller functions. Don't change behavior. All tests must still pass." |

- For a large task, ask for a plan first: "Read the code and suggest a plan. Don't change anything yet."
- Start a new conversation for each new task. In Claude Code, type `/clear`.

## How the AI knows your rules

- At the start, Claude Code reads `CLAUDE.md`. Its only line, `@AGENTS.md`, means "read that file too".
- When it works in a service, it also reads that service's `CLAUDE.md` and `AGENTS.md`.

The rules live in `AGENTS.md` because many other AI tools read that file name as well. Keep every `CLAUDE.md`: without it, Claude Code can miss the rules beside it.

To keep the rules useful:

- Add a rule when the AI makes the same mistake twice.
- Delete rules that are out of date or obvious from the code. Short files are followed better.
- Put rules for one service in that service's `AGENTS.md`.

`.claude/settings.json` lets Claude run the `make` checks without asking each time and stops it from opening `.env`. This is a safety net, not full protection: a program that Claude runs can still read that file.

## Adding a service

```bash
cp -r services/api services/payments
```

1. Replace `api` with `payments` inside the new folder, and set its commands and rules.
2. To run it in Docker, add a `Dockerfile` and an entry in `deploy/compose.yaml`.
3. Add it to `docs/architecture.md`.

`make` and the automatic checks find the new folder by themselves. The exception is GitLab with one job per service: add a job for the new one in `.gitlab-ci.yml`.

## Common problems

| Message | What to do |
|---|---|
| `make: command not found` | Install Make (see the tools table), then open a new terminal |
| `TODO: set 'test' in services/...` | Put the real command in that `Makefile`, or delete the service if you don't need it |
| `missing separator` | A command line in a `Makefile` starts with spaces. It must start with a Tab |
| `.env` not found | `cp .env.example .env` |
| `failed to read dockerfile` | Add a `Dockerfile` to that service, or remove it from `deploy/compose.yaml` |
| Port is already in use | Change `API_PORT` or `UI_PORT` in `.env` |

Learn more: [Claude Code best practices](https://code.claude.com/docs/en/best-practices) · [AGENTS.md format](https://agents.md) · [Architecture of this project](docs/architecture.md)
