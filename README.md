# repo-kit

![Repo Score](./.github/repo-score.svg)

**repo-kit** is a tiny CLI that helps you make any repository look and feel “production-ready” in minutes:

- **scan**: evaluate a repo and output a **Repo Score (0–100)** with actionable checks
- **apply**: generate a **professional open-source kit** (docs + GitHub templates + CI + release workflow)  
  *safe by default: won’t overwrite existing files*
- **badge**: generate and embed a **local score badge SVG** (+ optional common GitHub shields)

> Goal: repo hygiene as a one-command workflow — **lint-like checks + minimal changes**.

---

## Why repo-kit

Open-source repositories often miss basic “trust signals” (license, contributing guide, CI, templates). repo-kit makes these visible and easy:

- **For maintainers**: standardize repos quickly without rewriting existing docs
- **For teams**: apply a consistent OSS baseline across many repositories
- **For contributors**: clearer contribution flow via templates and policies

---

## Install

```bash
pipx install repo-kit
# or
pip install repo-kit
```

Verify:

```bash
repo-kit --help
```

> Tip: If you use conda/venv, prefer `python -m pip install repo-kit` to ensure the package is installed into the active environment.

---

## Quickstart

### Scan a local repository

```bash
cd /path/to/your/repo
repo-kit scan .
```

### Scan a GitHub repository

```bash
repo-kit scan https://github.com/OWNER/REPO
```

### Apply templates (safe by default)

```bash
repo-kit apply --stack python
```

### Generate/update badges

```bash
repo-kit badge
```

---

## Usage

### `repo-kit scan <path-or-github-url>`

- Prints a **Repo Score** and checklist
- Supports multiple output formats for CI and reporting

Examples:

```bash
repo-kit scan .
repo-kit scan . --format md
repo-kit scan . --format json > repo-kit-report.json
```

Fail the command if the score is below a threshold (useful for CI gating):

```bash
repo-kit scan . --fail-below 80
```

---

### `repo-kit apply`

Generates missing files and directories to bring your repo up to a “professional OSS baseline”.

Default behavior:
- **Does not overwrite** existing files
- Only writes what’s missing (minimal change strategy)

Examples:

```bash
repo-kit apply --stack node
repo-kit apply --stack python
repo-kit apply --stack go
repo-kit apply --stack rust
repo-kit apply --stack generic
```

Force overwrite (use with care):

```bash
repo-kit apply --stack python --force
```

What it can generate (v0.1):

- `README.md` (skeleton)
- `LICENSE` (MIT)
- `CONTRIBUTING.md`
- `CODE_OF_CONDUCT.md`
- `CHANGELOG.md`
- `SECURITY.md`
- `.github/ISSUE_TEMPLATE/*`
- `.github/PULL_REQUEST_TEMPLATE.md`
- `.github/workflows/ci.yml`
- `.github/workflows/release.yml`
- `scripts/release.sh`

---

### `repo-kit badge`

- Creates `./.github/repo-score.svg`
- Inserts badges into README (best-effort, avoids duplicates)
- Optionally adds common shields (CI / License / Stars) when it can infer `OWNER/REPO`

Examples:

```bash
repo-kit badge
repo-kit badge --no-shields
repo-kit badge --force
```

---

## Repo Score checks (v0.1)

repo-kit currently scores repositories based on the presence of common OSS essentials:

- README presence + basic sections
- LICENSE
- CONTRIBUTING guide
- Code of Conduct
- Issue templates + PR template
- CI workflow
- Release workflow
- CHANGELOG
- Security policy

> The scoring rules are intentionally lightweight and fast. Contributions to improve detection (e.g., language-specific heuristics) are welcome.

---

## GitHub Action (example)

Use repo-kit in CI to keep repositories healthy over time.

Create `.github/workflows/repo-kit.yml`:

```yaml
name: repo-kit

on:
  pull_request:
  workflow_dispatch:

jobs:
  scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"

      - run: pip install repo-kit

      - name: Scan repo
        run: repo-kit scan . --format json > repo-kit-report.json

      - uses: actions/upload-artifact@v4
        with:
          name: repo-kit-report
          path: repo-kit-report.json
```

Optional: enforce a minimum score:

```yaml
      - name: Enforce score
        run: repo-kit scan . --fail-below 80
```

---

## Contributing

Contributions are welcome!

- Start with issues tagged **good first issue** (if available)
- Keep changes minimal and well-tested
- Run tests locally:

```bash
pip install -e ".[dev]"
pytest -q
```

---

## Roadmap

- Composite GitHub Action (`uses: <owner>/repo-kit@v1`)
- Smarter workflow detection (default branch, workflow file name inference)
- More scoring checks (tests, linters, security, release automation)
- Config file support (custom weights and rules)

---

## License

MIT. See `LICENSE`.
