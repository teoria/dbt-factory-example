# dbt-factory-example

A small dbt project for a made-up shop, on DuckDB. Its changes are made by [dbt-factory](https://github.com/teoria/dbt-factory), which is installed as a normal dependency.

The repository starts with every ticket open. Clone it, install it, and let the factory work through them.

## Install

You need [uv](https://docs.astral.sh/uv/), git, and [Claude Code](https://code.claude.com/docs/en/setup) signed in.

```bash
git clone https://github.com/teoria/dbt-factory-example
cd dbt-factory-example
uv sync
```

## Run all the tickets

Run them in this order. Approve DATA-102 before you start the next one, because an approval only holds while `main` stays where it was.

```bash
uv run factory run DATA-101
uv run factory run DATA-102
uv run factory review DATA-102
uv run factory approve DATA-102 --by YOUR_NAME
uv run factory run DATA-103
uv run factory run DATA-104
uv run factory status
```

| Ticket | What it asks for | What to expect |
|---|---|---|
| DATA-101 | A customer order summary | Ships by itself, because it only adds things |
| DATA-102 | Fix revenue that counts failed payments | Waits for your approval, because existing numbers change |
| DATA-103 | A mart with customer emails | Stops for a person, because personal data may not leave staging |
| DATA-104 | Monthly revenue by region | Ships by itself |

Claude does the work live, so results can vary. In our runs a ticket cost between $0.04 and $0.67. Shipped changes are merged into `main` on your machine only.

Then see new data turn into a ticket. This folder has a payment method the project doesn't know:

```bash
uv run factory watch --raw raw_data_incident
```

`make` lists the same commands as shortcuts.

## Start again

This throws away every shipped ticket, the incident tickets, and any other change you made to the project's files:

```bash
git reset --hard origin/main
rm -rf .factory factory/tickets/INC-*.yml
```

## What is where

| Folder | Holds |
|---|---|
| `models/`, `tests/`, `dbt_project.yml` | The dbt project |
| `raw_data/`, `raw_data_incident/` | Made-up source data as CSV files |
| `factory/tickets/` | One file per task |
| `factory/policy.yml` | What agents may change, and what needs approval |
| `factory/agent_rules.md` | How this project writes dbt |

To update the factory, change `rev` in `pyproject.toml` and run `uv sync`.
