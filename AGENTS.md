# lid-linear: agent instructions

The Linear extension for Lid (public, MIT). Manifests only: no code and no credentials, ever.
The system's docs are in [lid-system-docs](https://github.com/heylid/lid-system-docs); the
manifest format is `docs/extensions.md` there, and the work that made this extension is epic
[#109](https://github.com/heylid/lid-system-docs/issues/109).

## Layout

- `lid-extension.yaml`: the extension (`name: linear`, `format: 1`) and its integrations.
- `integrations/linear.yaml`: the `linear` integration: the `access` attachment parameter, the
  `linear` credential slot (`mcp-oauth` or `static-secret`), two `mcp` entries chosen by
  `access`, and the agent's instructions.
- `schemas/`: vendored JSON Schemas of lid-profiles (see `schemas/README.md`).
- `scripts/validate.py`: what CI runs. `scripts/vendor-schemas.sh` re-vendors the schemas.

## Rules

- Never put a secret in this repository. The manifest names a slot; Lid fills in the reference.
- An `mcp` entry with `credential` sets no `Authorization` header: Lid applies the credential.
- Changing a parameter, a slot or an MCP entry's `name` breaks every organization using the
  extension (Lid refuses to pin it without a migration). Add, don't rename.
- `access` is an enum, not a bool: `when` on a bool can't select the `false` case.
- Keep `scripts/validate.py` passing: `pip install jsonschema pyyaml; python3 -I scripts/validate.py`.
- Work on a branch, never `main`. PRs are squash-merged after a human approves.
