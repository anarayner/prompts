Set up the skeleton of a developer workflow in this repository: a markdown knowledge base plus project-level Claude Code settings. This step creates only the structure, the rules and the safety settings; commands (skills) and content come in later steps.

Work only inside this repository.

Rules for this session
- MCP tools (Jira, Bitbucket, Confluence and others): small read calls only, never a write tool.
- Don't change anything outside this repository: no changes to ~/.claude, ~/.claude.json, login or MCP settings. Don't read system or admin settings.
- First show me the full plan, every file and every command. Wait for my OK before writing or running anything.

1. .claude/settings.json
   - permissions.deny for every MCP tool that creates, changes or deletes anything: tickets, comments, pages, PRs (including approve, merge, decline), branches, files, sprints, versions, worklogs, Stack Overflow posts, pipeline retrigger and cancel, project creation, access provisioning.
   - Build the list from the MCP tools available in this session (names and descriptions) and the <skill-name> skill. Show me the exact list and mark any tool you are unsure about.

2. Structure: three layers. Ask me for the name of the first project folder.
   - shared/ (true for every project): process.md, glossary.md.
   - me/ (my own work and growth across projects; used for updates and the year-end review): wins.md, growth.md, feedback.md, ai-impact.md, and folders expectations/, initiatives/pr-review-skill/.
   - projects/<name>/ (one folder per project):
     project.md, index.md
     reference/: _inventory.md, timeline.md, architecture.md, flows.md, decisions.md, process.md, people.md, glossary.md, and folders raw/, how-built/, demos/
     current/: epic.md, changes.md, questions.md, ideas.md, and folders stories/, meetings/
     sdd/review.md
   - Every page in these layers gets only the page header (see CLAUDE.md) and a one-line purpose. Empty folders get a .gitkeep.
   - index.md at the root: one line per page of shared/ and me/, and one line per project pointing to its index.md. A project's index.md: one line per page of that project.
   - log.md at the root: journal of what was loaded or checked, when, from where and for which project. First entry: this setup.
   - README.md: what this repository is, and the one-time setup command from step 5.

3. CLAUDE.md at the repo root (under 150 lines). It is loaded in every session here, so it holds rules only; procedures go into skills later.
   - Active project: projects/<name>. Commands work on the active project unless I name another one.
   - Read the root index.md and the active project's index.md before opening other pages; open only what the task needs.
   - Layers: shared/ = how the firm works, true for every project; me/ = my own work and growth across projects; projects/<name>/ = everything about one project.
   - Where a fact goes: anything about one project goes to that project. A process moves to shared/ only when a firm-wide source confirms it (a firm standard, a shared pipeline template, a firm-wide Confluence page) or two projects show it the same way. If unsure, keep it in the project and mark it "may be company-wide". A project's process.md holds only what is specific to that project and links to shared/process.md for the rest.
   - Inside a project: reference/ = from project start to today (a snapshot, rarely changes); current/ = ongoing work. Finished work moves from current/ to reference/ from time to time.
   - me/:
     wins.md records everything I do, not only tickets: delivery, quality, process improvements, collaboration (helping, onboarding, reviews), visibility (updates, design forums, demos, presentations), initiatives (my skills, SDD, AI work), learning.
     expectations/ holds the documents on what is expected of me for What (results) and How (behaviours), one file per document.
     feedback.md holds feedback about me from my manager and others. Feedback about me goes only here.
     growth.md turns expectations and feedback into areas to improve: what is expected, what I will do, how progress shows, which wins prove it.
     initiatives/ has one folder per side initiative: plan, people, decisions, feedback, usage.
   - Project facts go only into this repository, never into auto memory; auto memory is for my preferences only.
   - Write tools are blocked in .claude/settings.json, even where another skill allows them on request. Never work around the block. If a task needs a write (for example a Jira comment), give me the text and I will post it myself.
   - For how the MCP tools behave (parameters, limits, call sequences), follow the <skill-name> skill.
   - Every fact has a source (ticket key, PR number, page link, email date). No source, no fact. Anything inferred is marked "inference".
   - Trust order when sources disagree: code and merged PRs > closed tickets > Confluence (with its update date) > demos > chats and email. Never resolve a conflict silently.
   - A project's current/questions.md gets only gaps that matter for future work: source conflicts, choice of approach, scope changes, unusual patterns. Other gaps are marked "why unknown" on the page itself.
   - Summaries, not retellings: from comments and chats keep only decisions, scope changes and blockers. No personal opinions about other people.
   - Passwords, tokens, keys and other credentials are never copied anywhere; replace them with [REDACTED].
   - Material I paste in (meeting summaries, notes, demo text, answers from other tools) is kept unchanged, apart from the rule above, in the project's reference/raw/; expectation documents go to me/expectations/ with date and source. Anything generated by an AI tool is marked "needs verification" until code, Confluence or a person confirms it.
   - Page header:
     ---
     updated: YYYY-MM-DD
     sources: [...]
     status: draft | verified
     ---
   - Every command ends with a local git commit with a clear message. Never push; I push myself.
   - Record formats (use "—" for <project> when an entry is not tied to one project):
     questions.md: "- [ ] Q-012 · open · for: refinement 2027-01-14 · ask: @Name", then lines "Question:", "Why it matters:", "Context: ticket, PR". Status: open -> asked -> answered.
     me/wins.md: "- 2027-01-08 · <project> · delivery | quality | process | collaboration | visibility | initiative | learning · what | how · what was done (source) · growth: G-01" (the growth link only when the entry supports a growth area).
     me/growth.md: "## G-01 · <area> · what | how", then lines "Expected:" (with its source), "Actions:", "Progress shows as:", "Evidence:" (links to wins), "Status: open | improving | met".
     me/feedback.md: "- 2027-01-15 · <who> · 1:1 | review | message · what was said · growth: G-01"
     me/ai-impact.md: "- 2027-01-10 · <project> · <initiative or area> · what happened · effect · source: PR/ticket/comment · time estimate: —". Estimates are marked as estimates.
   - Project settings (Jira key, board, Confluence space, repositories) live in each project's project.md.

4. project.md of the first project: Jira project key, refinement board, Confluence space, main repositories. Ask me for them. If I don't know, list candidates from small read calls and let me choose.

5. A git pre-commit hook in .githooks/pre-commit that blocks commits containing likely credentials (passwords, tokens, keys). Enable it with: git config core.hooksPath .githooks. Test it with a fake one, then remove the test.

Finish with one commit of the whole setup and a short report: what was created, what was checked, what did not work.
