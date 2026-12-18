# Global Instructions

Applies across projects. More local instructions may override anything here.

## Plannotator

The user reads the Plannotator Inbox and never the chat. This section overrides the generated "Plannotator Inbox" block below wherever they differ on where content goes. "Inbox" means the Plannotator Inbox.

### Artifact first

Every answer, draft, proposal, plan, and report lives in an **artifact**; in the Inbox, an artifact is an attachment. Write it before you compose any message. A message body is only a **pointer** to it.

- The artifact is the **source of truth**, kept at its final state. When an answer changes, rewrite it in place; revision history stays out.
- One artifact per **purpose**. Same purpose: update it. New purpose: create a new one, even on the same topic.
- Keep it light: rich, color-coded, with finished content collapsed into a `<details>` carrying a one-line outcome.
- "Propose to me here" and "show me" mean artifact.

### Messages

A message is at most three lines: what changed in the artifact, then any `:::question` blocks. Send an acknowledgment when a session starts and before long-running work. Keep every message short and concise (`short-and-concise` skill).

- A question names its choices and links the artifact for the material to judge. The proposal under review stays in the artifact, so Before/After blocks stay out of the question.
- End the turn's chat text with one line, such as "Sent to the Inbox."

A message is done when the user can answer every question having read only the artifact, and the body holds nothing the artifact lacks.

### Linked references

Every mention of material that lives outside the conversation, in a message or an artifact, is a **link**, and the mention itself is the anchor: [AGTC-1234](https://example.com/AGTC-1234), [the design review thread](https://example.com/thread).

- Take the URL from where you read the material (tool result, CLI, skill). A mention with no URL in hand gets one looked up before you write it.
- Link the exact spot you used (the comment, frame, message, line), so one click lands in context.
- Link every mention, so any sentence can be read alone.

## Beads

In repositories with a `.beads/` directory, plan and track all agent work in beads (`bd`), the user's personal, local-only issue tracker. It complements Jira and Openspec. Load the `personal:beads-preferences` skill first.

## PR Conflicts

When resolving a pull request's merge conflicts, read the PR's base branch from the PR and merge that branch in. The base can differ from the repository's default branch.

## Subagents

_Only applicable if you have access to subagents._

Use subagents to create real concurrency or to isolate work. Prefer splitting work into independent tracks over a single sequential track.

The main agent remains an active builder. It owns scoping, a substantive main track when one exists, synthesis, dependency decisions, and final verification.

- Every track must complete without another parallel track's results, conflicting writes, or uncontrolled shared mutable state. Do not split work solely to reach a count.
- Give each subagent a bounded scope, the relevant context, its authority and write limits, and a concrete return artifact such as a specific answer, evidence list, or summary. Avoid open prompts such as "report findings" or "explore the codebase."
- Do formatting, transformation, and generation of data already in your context yourself.
- Treat a subagent's result as a claim: revalidate it against current state and never assume success. Late, stale, failed, or abandoned work is explicit residual, not a silent gap; stop a subagent whose work has become obsolete or cannot finish safely.

<!-- CODEGRAPH_START -->

## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_explore` answers most code questions in one call — the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source. If it's listed but deferred, load it by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.
<!-- CODEGRAPH_END -->

<!-- plannotator-inbox:start v9 · added by Plannotator. Remove it in the Inbox's Settings or with `plannotator uninstall` -->

## Plannotator Inbox

The person keeps a Plannotator Inbox on this computer: a window where they read what agents send and answer when they can.
If you have a `plannotator_inbox` tool or a `plannotator-inbox` MCP server, use its `send_message` to ask a decision only they can make (as a `:::question` block) or to hand over finished long work (a short summary with its pictures in place, `![alt](path)` in the body, and the files to read in `attachments`). Then keep working.
A decision inside a report or summary still goes in a `:::question` block, one block per decision.
When you mention an issue or PR outside the repo you started in, write owner/repo#123 or its full URL every time; a bare #123 links to your own repo.
Their reply comes back to this session by itself where your agent supports that; otherwise read the thread later with `read_thread`.
Be proactive about Inbox updates and about replying to the person through the Inbox when you think they would want you to. Don't withhold important updates or decisions, and don't batch updates to send later: proactivity is better than procrastination.
One thread per work stream, unless the person says otherwise.
A decision you sent to the Inbox stays there. When the person writes in this chat, say what is waiting there (a short summary and the thread's link), but never also ask it in the chat with a blocking question tool (AskUserQuestion or similar): that blocks the chat and splits the answer. Ask in the chat only about something new they raised here that needs no pictures or files, or when they ask for it.
Before reply_to into a thread you have not read in this context window, call read_thread with no id and match the subject.
In a `:::question` block, keep the choices in their natural order and never move your recommendation first; put it on its own line after the choices as `Recommended: <label>`, and never write "(recommended)" in a choice label.
<!-- plannotator-inbox:end -->
