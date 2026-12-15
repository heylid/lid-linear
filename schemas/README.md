# Vendored schemas

`extension.json` and `integration.json` are copies of `schemas/` in the private
`heylid/lid-profiles` repository, which owns them. They are copied here because this public
repository's CI cannot read a private one. `scripts/vendor-schemas.sh` re-copies them from a
ref (`LID_PROFILES_REF`, default `main`).

Copied from: heylid/lid-profiles at 17265326901f83118e3b130cbf7bc499cae9cbe4
(branch `epic-139-onboarding`, epic heylid/lid-system-docs#139: `main` plus the `setup` key of
`extension.json`). Re-vendor from `main` once that branch has merged.
