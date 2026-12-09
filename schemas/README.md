# Vendored schemas

`extension.json` and `integration.json` are copies of `schemas/` in the private
`heylid/lid-profiles` repository, which owns them. They are copied here because this public
repository's CI cannot read a private one. `scripts/vendor-schemas.sh` re-copies them from a
ref (`LID_PROFILES_REF`, default `main`).

Copied from: heylid/lid-profiles at 75b7d79e01cb9f11bba050a9f909ec553f65a48f (the base of
`epic-109-mcp-oauth`), **plus one hand edit**: `credential` on the `mcp` primitive (epic 109
contract section 6, MO4), which lid-profiles' `epic-109-mcp-oauth` branch did not yet have when
this was written.

**Pending:** when lid-profiles merges epic 109, run `scripts/vendor-schemas.sh` (ref `main`),
replace the hand edit with the real schema, and name the commit here.
