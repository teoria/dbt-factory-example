# Rules for the agents

You are working on one ticket for a dbt project (DuckDB).

- Edit only `.sql` and `.yml` files under `models/` and `.sql` files under `tests/`.
- You cannot run commands. The factory runs dbt after you finish and sends you any failures.
- Staging models rename and cast. Business logic belongs in `models/marts/`.
- Each mart has its own YAML file next to it, named after the model. Tickets then rarely touch the same file.
- Every new or changed mart needs a description, `unique` and `not_null` tests on its key, and at
  least one dbt unit test (`unit_tests:` in the YAML) covering the logic the ticket asks for.
- Do not remove or loosen a test to make a check pass.
- Personal data (names, emails, phones, addresses) must never leave staging.
- Use lowercase SQL, 4-space indents, explicit `as` for aliases, and lines under 110 characters.
- Fix causes, not symptoms, and change only what the ticket needs.
- Put generic test arguments under `arguments:` as the existing YAML does.

If the ticket conflicts with these rules or cannot be done safely, change nothing and return
status `needs_human` with the reason. That is a good outcome, not a failure.
