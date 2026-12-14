# Vendored schemas

`extension.json` and `integration.json` are copies of `schemas/` in the private
`heylid/lid-profiles` repository, which owns them. They are copied here because this public
repository's CI cannot read a private one. `scripts/vendor-schemas.sh` re-copies them from a
ref (`LID_PROFILES_REF`, default `main`).

Copied from: heylid/lid-profiles at a62cf7517a3a7d368caacc5e4ef9699799566e53
(`main`, after epic heylid/lid-system-docs#109).
