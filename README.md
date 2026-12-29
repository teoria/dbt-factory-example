# dbt-factory-example

A small dbt project for a made-up shop, on DuckDB. Its changes are made by [dbt-factory](https://github.com/teoria/dbt-factory), which is installed as a normal dependency.

## Try it

You need [uv](https://docs.astral.sh/uv/), git, and [Claude Code](https://code.claude.com/docs/en/setup) signed in.

```bash
git clone https://github.com/teoria/dbt-factory-example
cd dbt-factory-example
uv run factory run DATA-104
uv run factory status
```

The first `uv run` installs everything. A ticket costs roughly $0.30 to $0.70 in Claude usage. When a change ships, it is merged into `main` on your machine, and you push it yourself.

| Ticket | What it asks for | What to expect |
|---|---|---|
| DATA-101 | A customer order summary | Already shipped |
| DATA-102 | Fix revenue that counted failed payments | Already shipped, after a person approved it |
| DATA-103 | A mart with customer emails | Stops for a person, because personal data may not leave staging |
| DATA-104 | Monthly revenue by region | Not started, so it is the one to run |

To see new data turn into a ticket, run `uv run factory watch --raw raw_data_incident`. That folder has a payment method the project doesn't know.

`make` lists the same commands as shortcuts.

## What is where

| Folder | Holds |
|---|---|
| `models/`, `tests/`, `dbt_project.yml` | The dbt project |
| `raw_data/`, `raw_data_incident/` | Made-up source data as CSV files |
| `factory/tickets/` | One file per task |
| `factory/policy.yml` | What agents may change, and what needs approval |
| `factory/agent_rules.md` | How this project writes dbt |

To update the factory, change `rev` in `pyproject.toml` and run `uv sync`.
