# Setting up Linear for Lid

The Linear integration gives the agent Linear's remote MCP server (`https://mcp.linear.app/mcp`):
find, create and update issues, projects and comments. Lid applies the credential to requests to
`mcp.linear.app` only; the sandbox never holds it. The agent acts as whoever the credential
belongs to, so what it can do is what that person (or key) can do.

## What Lid asks for

| Where | Name | What to choose |
|---|---|---|
| Credential slot | Linear | Either **Connect with Linear** (OAuth) or a Linear API key |
| Attachment | `access` | `full` (default): the agent may create and change things. `read_only`: it gets only read tools, from `https://mcp.linear.app/mcp/readonly` |

## Choose OAuth or an API key

| Choose | When |
|---|---|
| **OAuth** (recommended) | You can sign in to Linear in your browser. Lid keeps the tokens and renews them. You pick the teams at the consent screen. |
| **API key** | You want a key with limited permissions or limited teams, or a key that a bot user owns. |

Whether an OAuth token works on the read-only server is not documented by Linear. The sure way
to a read-only agent is an API key created with only the **Read** permission, with `access` set to
`read_only`. With OAuth, Linear documents read-only access on its consent screen (use it with
`access` `full`).

## OAuth

1. In Lid's credential form for Linear, choose OAuth (**Connect with Linear**).
2. Sign in to Linear. On the consent screen choose the teams to share, all or some, and read-only
   access if you want it.
3. You return to Lid with the credential connected. If the sign-in expires or Linear revokes it,
   Lid shows that the credential needs signing in again: choose **Sign in again**.

## API key

1. Open <https://linear.app/settings/account/security> (**Settings**, **Account**, **Security &
   access**) and create a personal API key.
2. Give it a label. Under permissions choose what the agent needs:
   - **Read** only, for a read-only agent. Also set `access` to `read_only`.
   - **Create and update issues** and **Create comments** for an agent that files and comments
     but changes nothing else.
   - **Write** for the full set. Do not choose **Admin**.
3. Limit the key to the teams the agent works in, if Linear offers that choice.
4. Copy the key into Lid's credential form (never into the chat). Lid sends it as
   `Authorization: Bearer <key>` to `mcp.linear.app`. Lid does not test a key when it saves it,
   so a mistyped key shows up on first use.

Workspace members can create personal API keys only if an admin allowed it: an admin turns on
**Member API keys** under **Settings**, **Administration**, **API**. Without it the option is
missing; ask an admin, or use OAuth.

## Failures

| What you see | Cause and fix |
|---|---|
| Linear needs to be connected again, or the agent reports it was refused | The OAuth sign-in expired or was revoked: **Sign in again** from the Credentials page in Lid. For an API key: the key was revoked or mistyped, so make a new one and replace the credential. |
| Every call fails as unauthorized with an API key | The key is wrong, revoked or copied with extra characters. Make a new one. |
| The agent can read but not create or change issues | `access` is `read_only`, or the key has only **Read**. Set `access` to `full` and use **Write**, or **Create and update issues**. |
| A team or its issues are missing | The OAuth consent or the key was limited to other teams. Sign in again and choose the team, or create a key that includes it. |
| No option to create an API key | **Member API keys** is off. Ask a workspace admin to turn it on (**Settings**, **Administration**, **API**), or use OAuth. |
| Errors only on the read-only server with OAuth | Not documented by Linear. Use an API key with only **Read**. |

Sources: [Linear MCP server](https://linear.app/docs/mcp),
[API and webhooks](https://linear.app/docs/api-and-webhooks),
[Linear developers: GraphQL API](https://linear.app/developers/graphql).
Linear's error wording varies, so this table describes symptoms.
