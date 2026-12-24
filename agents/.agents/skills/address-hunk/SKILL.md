---
name: address-hunk
description: Evaluate and act on active Hunk review comments. Use when asked to address Hunk feedback and implement the changes supported by the review and current code.
---

# Address active Hunk review comments

Evaluate the developer's active Hunk comments and implement the changes supported by the code and the review context. Follow repository instructions and preserve existing staged and unstaged work.

## Find the comments

1. Use the supplied Hunk session ID, or run `hunk session list --json` and match the session to the current repository, worktree, and review. Ask which session to use if the match is ambiguous.
2. Run `hunk session comment list <session-id> --type user --json`. Read the same session with `--type all` when replies matter. Check the installed CLI's help if the syntax differs.
3. Use thread history and available status information to identify active developer feedback. Record the ID, location, and requested outcome for each item. If the session is inaccessible, ask for the comment export or pasted threads and continue with any feedback already supplied.

## Evaluate and act

- Read the full thread, relevant diff, current code, and affected callers or tests. If an anchor moved, locate it using the original diff and symbol.
- When the feedback holds up, make the smallest coherent change that satisfies it. If the concern is valid and a different implementation better preserves behavior or fits the codebase, use that implementation when it fulfills the same intent and explain the choice.
- Push back when the premise is incorrect or the requested change would introduce a concrete regression or an unjustified tradeoff. Leave that item unapplied, cite the evidence in your summary, and suggest an alternative when one addresses the underlying concern.
- Verify requests that the current code already satisfies. For ambiguity that materially affects behavior or scope, ask a focused question and continue with independent comments.

## Verify and report

- Review the final diff against the comments and run focused repository checks for the affected behavior. Report what passed, what failed, and what you could not verify.
- Re-list the same Hunk session before finishing when available and account for new or updated developer feedback.
- Summarize each comment by ID and file or symbol. Use **Fixed**, **Fixed with an alternative**, **Already addressed**, **Pushback**, or **Blocked**. Include the change, supporting evidence, or decision needed.
- Reply in Hunk, change thread state, commit, or push only when the developer explicitly asks.
