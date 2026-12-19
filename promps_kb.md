# Environment capability check (read-only)

I'm setting up a local developer workflow for my day-to-day work on this team's project (meeting prep, notes, status updates), using Claude Code skills, hooks and the MCP tools available here. Please check what this environment supports.

Rules:
- Read-only: don't create, edit, comment, transition or delete anything, and don't change local files or settings. If a check would need a write, answer from the tool description.
- Only read settings and files available to my user account; don't try to access restricted or system-level paths.
- Use small test calls (5 results or fewer) on anything you can see.
- Keep the report generic, about capabilities, not content: no names or keys of projects, repos, spaces, tickets or people, no URLs, no internal platform names, no secrets. Name MCP servers by category (Jira, Bitbucket, Confluence, Stack Overflow, AWS, Other).
- If you can't verify something, say "Unknown".

For each item give: Yes / Partial / No / Unknown, how you checked (test call / description / config), and limits (page size, pagination, truncation).

1. Environment: Claude Code version; is the home directory persistent; are git, python3, jq, rg available; can I use ~/.claude/skills, ~/.claude/CLAUDE.md, ~/.claude/agents; do my user-level settings (~/.claude/settings.json) allow hooks, and is anything visibly blocked; is the Agent/Task (subagent) tool available; where are session transcripts stored.
2. Jira: JQL search; child issues of an epic; comments; change history; boards, sprints, backlog, saved filters; which write actions exist (don't use them).
3. Bitbucket: list repos; list PRs by state and date; PR title, description, author, dates, branch (are Jira keys visible?); PR comments; commits; list of changed files without the diff; diff on request; read files; code search; commit search by message; build status.
4. Confluence: search; full page read and its format; child pages and space tree; last-modified date and history.
5. Stack Overflow: search; read a question with its answers.
6. AWS and any other MCP servers: what they expose; read-only or not.
7. Limits seen: truncation of large responses, rate limits, timeouts.

End with the 5 limitations most likely to affect: reading all PRs of 4-5 epics (without diffs) grouped by Jira ticket; preparing meeting briefs from Jira and Confluence; session-start and session-end hooks.
