# wit

A content backbone for digital gardens. `README.md` maps the specs in `docs/`, which follow SPECial.

- One Bun workspace: the server and editor are in `app/`, the SDK packages in `packages/`.
- `just check` builds the packages, typechecks and runs the tests against a scratch Postgres.
- Migrations are hand-written SQL in `app/drizzle/`. Never run `drizzle-kit push`.
- Tools come from the families in `flake.nix`, which `theoryzhenkov/repo.nix_project` defines.
