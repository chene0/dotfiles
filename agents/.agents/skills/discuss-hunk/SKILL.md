---
name: discuss-hunk
description: Assess active Hunk review comments in chat. Use when asked to discuss Hunk feedback or evaluate its technical merits in a read-only review.
---

# Discuss active Hunk review comments

Review the developer's active Hunk comments and give your technical assessment in chat. This is a read-only review. Keep the working tree, Git state, and Hunk threads intact.

## Find the comments

1. Use the supplied Hunk session ID, or run `hunk session list --json` and match the session to the current repository, worktree, and review. Ask which session to use if the match is ambiguous.
2. Run `hunk session comment list <session-id> --type user --json`. Read the same session with `--type all` when replies matter. Check the installed CLI's help if the syntax differs.
3. Use thread history and available status information to identify active developer feedback. If the session is inaccessible, report the lookup failure and ask for the comment export or pasted threads.

## Evaluate and respond

- Read the full thread, relevant diff, current code, and affected callers or tests. If an anchor moved, locate it using the original diff and symbol.
- Identify the concern behind each comment. Check whether it applies, whether the suggested change would address it, and what behavior or complexity the change would introduce.
- Push back when the premise is incorrect, the concern is already covered, or the proposed fix creates a concrete downside. Cite the relevant code or behavior. If the concern is valid and the proposed fix is risky, suggest a smaller or safer approach.
- Distinguish correctness issues from reasonable preferences. Ask a focused question when the answer would change your recommendation. Continue evaluating independent comments.

In chat, summarize each comment by ID and file or symbol. Give a verdict of **Agree**, **Agree with an alternative**, **Push back**, **Already addressed**, or **Needs clarification**. Explain your reasoning and give a recommended next step where applicable.
