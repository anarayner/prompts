Learn review rules from the PR history of this repo. Do not
change the repo, the PRs or any skill. Write only to
~/pr-lessons/. No people's names, no secrets.
Stop after every step, show the result, wait for my OK.

PR review, in this order:
1. First line: can it be merged, and the main reason as the
   user of the product would see it.
2. What this PR does: before -> after, with one example using
   real values.
3. Must fix, worst first. For each: what will happen, why,
   where (file:line), how to fix.
4. Ticket: how many requirements are done. List only those
   missing or needing a manual check.
5. Other repos: one line.
6. Questions for the author.
7. Not checked.

Style, also for edit proposals and reports:
- One screen. Short sentences. Skip empty parts.
- Effect first, then files and code.
- Explain a technical term the first time you use it.
- Good first line: "Do not merge yet: customers will see an
  empty order total."
- Bad first line: "1 High: contract mismatch in OrderDto."
- Before sending, check: would someone who never opened this
  PR understand the first three lines? If not, rewrite them.

Show me the diff before saving. 

--------------------------

STEP 1. COLLECT EVERYTHING
- Count merged PRs of the last 12 months and their human
  comment threads. Say how you will read them.
- Put the 10 newest PRs with comments in holdout.md. Do not
  read their comments.
- After my OK, save all other threads to threads.jsonl with a
  script: id, date, file, comment, replies, link, the commit
  it was written on, and if that code changed later.
- The number saved must equal the number counted.

STEP 2. SORT EVERYTHING
- Read all threads in batches of 100. Do not stop early.
- Give every id a topic, or "dropped" with a reason. Drop only
  bots, thanks and what a linter catches.
- Recheck 20 random dropped ones. If 2 or more were useful,
  fix the filter and repeat.

STEP 3. FIND WHAT REVIEW MISSED
- Look at reverts, hotfixes and Jira bugs of the same period.
  Find the PR that caused each one. Add it as a topic.
- Show: topic, number of PRs, latest date, files, did authors
  change the code, did it cause a real bug.

STEP 4. BLIND TEST
- Take the 20 strongest topics: frequent, or rare but tied to
  a real bug. Use 2 examples for each.
- Give a fresh opus agent only the code as it was BEFORE the
  fix. No link, no comment, no hint. Does it find the problem?
- Found both times: drop the topic. Otherwise write a rule:
  when it applies, what to check, why, when it does NOT
  apply, one link.
- At most 15 rules, in team-lessons.md.

STEP 5. FINAL TEST on the PRs in holdout.md
- Review the code before the fixes twice, with fresh agents:
  with the rules and without. Only then read human comments.
- Show: found by people, found without rules, found with
  rules, false alarms.

--------------------------

I did not understand this answer. Rewrite it for someone who
has never seen this PR: what will happen to the user, why,
and what to do. One screen. Do not review the code again.

The second version is what I want. What one or two rules in
the Report section of team-lite would make the first answer
come out like this? Prefer changing an existing rule over
adding a new one. Show me the diff before saving.

----------------------------
Update the existing context.md file (keep it under 70 lines, short lists, do not touch SKILL.md):
1. Move the "READING THE PR" section to #1 at the top.
2. In "TICKET", specify: read the ticket, acceptance criteria and comments via Jira MCP; if Jira MCP is not connected, stop and tell me to connect it.
3. In "OTHER REPOS", use origin/develop as the default branch (or main/master if absent) in the git grep step.

Show me the updated context.md before saving.
