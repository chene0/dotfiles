---
name: discuss-tuicr
description: Assess developer feedback in a tuicr review and discuss its technical merits in chat. Use for a read-only assessment of tuicr comments.
---

# Discuss tuicr review comments

Give a technical assessment in chat. Keep the working tree, Git state, and tuicr review state intact.

## Find the comments

1. Use the supplied session slug or JSON path. Otherwise, run `tuicr review list --repo <checkout-root>` and match the checkout, worktree, and review scope. Use the matching persisted session if the reviewer has closed the TUI. Ask which session to use if multiple sessions fit.
2. Run `tuicr review comments --repo <checkout-root> --session <slug>` for a local slug. For a PR slug or a session JSON path, run `tuicr review comments --session <session>`. For session matching, diff reconstruction, or an empty result, see the [tuicr skill](../tuicr/SKILL.md).
3. Identify relevant developer comments by author, ID, location, side, and available state. Include pertinent local drafts and interpret untyped comments by their content. If lookup fails, explain the failure and ask for an export or pasted comments.

## Evaluate and respond

- Read the comment against the reviewed diff and the current code. Inspect affected callers or tests when they bear on the concern. If an anchor moved, follow the reviewed line and surrounding code to its current location.
- Explain whether the concern applies, whether the suggestion would address it, and what behavior or complexity would change. Ground pushback in the code or observed behavior. Suggest a smaller or safer approach when it meets the same intent.
- Distinguish correctness from preference. Ask a focused question if an answer would change the recommendation, and continue evaluating independent feedback.
- In chat, identify each comment by ID and file or symbol. Give an **Agree**, **Agree with an alternative**, **Push back**, **Already addressed**, or **Needs clarification** verdict where applicable, with the reason and any relevant next step. Answer direct questions in chat.
