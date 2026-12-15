# lid-linear

The Linear extension for [Lid](https://heylid.com): Linear's remote MCP server for the agent,
by OAuth or API key. It is built into Lid: Lid pins a commit of this repository and ships it.

## What it does

Add the **Linear** integration to a profile and the agent gets Linear's MCP server
(`https://mcp.linear.app/mcp`): tools to find, create and update issues, projects and comments.
The agent is told to look things up before changing them, to avoid duplicate issues, and to
report what it changed.

### Settings

| Where | Name | Meaning |
|---|---|---|
| Integration | Linear | A credential slot: an OAuth sign-in (`mcp-oauth`) or a Linear API key (`static-secret`). |
| Attachment | `access` (`full` default, or `read_only`) | `read_only` uses `https://mcp.linear.app/mcp/readonly`, which only exposes read tools. |

### The credential

- **OAuth** (recommended): "Connect with Linear" in the web app signs you in at Linear; Lid
  keeps the tokens and refreshes them. The token is applied only to `mcp.linear.app`.
- **API key**: create one in Linear (Settings, Security & access) and give it to the
  integration. It is sent as `Authorization: Bearer <key>` to `mcp.linear.app` only. For
  read-only access, create the key with only the Read permission. There is no cheap check of a
  key on that host, so Lid doesn't test it when you save it.

**Unverified:** `read_only` with an OAuth credential. The OAuth token is issued for the resource
`https://mcp.linear.app/mcp`, and Linear may refuse it on `/mcp/readonly`. This is checked on a
preview with a real workspace before release. An API key is not affected.

The agent can do anything the credential can, so prefer `read_only` when the task only reads.

## The setup guide

`setup.md` is the extension's setup guide, named by `setup: setup.md` in `lid-extension.yaml`. Lid
serves it to the person connecting Linear and to Lid's setup agent, which reads it before telling
the user what to create. It covers where to create the credential, the exact permissions and
why, what to enter for each setting, and a Failures table that maps an error to its fix. It says when to prefer OAuth or an API key, where a key is created and which
permission to give it, and what `access: read_only` changes.
It is Markdown, at most 16 KiB, with no templates (`{{ ... }}`), and it must keep a `## Failures`
section. Every step is checked against the provider's current documentation, which the guide
links; the provider's wording may change, so update the guide when it does.
`scripts/test-setup-guide.sh` tests these checks, and the validator runs them.

## How it is laid out

See [`AGENTS.md`](AGENTS.md). The format is specified in
[`docs/extensions.md` in lid-system-docs](https://github.com/heylid/lid-system-docs/blob/main/docs/extensions.md).

## Development

CI validates the manifests against the JSON Schemas vendored in `schemas/` (copies from the
private lid-profiles; see [`schemas/README.md`](schemas/README.md)). Locally:
`pip install jsonschema pyyaml` and `python3 -I scripts/validate.py`; `scripts/test.sh` runs negative tests of those checks and `scripts/lint.sh` runs shellcheck on the scripts. The check is lighter
than lid-profiles' build: it also checks that `credential` names a slot and that each `when`
names an attachment parameter and one of its values, but not templates, credential rules or size
limits.

## License

MIT, see [`LICENSE`](LICENSE).
