---
name: address-tuicr
description: Evaluate developer feedback in a tuicr review and implement changes supported by the current code. Use when asked to address, fix, or act on tuicr comments.
---

# Address tuicr review comments

Evaluate the developer's feedback before making changes. Follow repository instructions and preserve existing staged and unstaged work.

## Find the comments

1. Use the supplied session slug or JSON path. Otherwise, run `tuicr review list --repo <checkout-root>` and match the checkout, worktree, and review scope. Use the matching persisted session if the reviewer has closed the TUI. Ask which session to use if multiple sessions fit.
2. Run `tuicr review comments --repo <checkout-root> --session <slug>` for a local slug. For a PR slug or a session JSON path, run `tuicr review comments --session <session>`. For session matching, diff reconstruction, or an empty result, see the [tuicr skill](../tuicr/SKILL.md).
3. Record each relevant developer comment's ID, location, side, and requested outcome. Use the author, comment type, and available state to distinguish developer feedback from agent comments. A developer's local draft can be actionable. Read the comment itself to distinguish an edit request from a question or praise. If lookup fails, ask for an export or pasted comments and use any feedback already supplied.

## Evaluate and act

- Read the comment in its review diff, then inspect the current code and affected callers or tests. If the anchor moved, find the current location using the reviewed line and its surrounding code.
- Make the smallest coherent change that satisfies valid feedback. If another implementation better preserves behavior and meets the request, use it and explain the choice.
- Answer questions in chat. Verify feedback the code already satisfies. If a proposed change would introduce a concrete regression or an unjustified tradeoff, explain the evidence and suggest an alternative when it addresses the concern. Ask about ambiguity that materially changes behavior or scope while continuing with independent feedback.

## Verify and report

- Review the final diff against the feedback and run focused checks where authorized by the repository and user. Report pass, failure, and unverified behavior.
- Re-read comments from the same session before finishing where available and account for new or updated feedback.
- Summarize each relevant comment by ID and file or symbol. Use **Fixed**, **Fixed with an alternative**, **Already addressed**, **Answered**, **Pushback**, or **Blocked** and explain the result.
- Add comments to tuicr, change the review state, stage, commit, push, or publish only when the developer explicitly asks for the action. Check the installed CLI before claiming a review operation is supported.
