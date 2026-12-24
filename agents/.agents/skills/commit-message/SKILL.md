---
name: commit-message
description: Draft a Conventional Commit message from the staged Git diff. Use when asked to write a commit message for the staged changes.
---

# Generate Commit Message

Generate a concise, descriptive Git commit message based on the staged changes.

## Guidelines

- Use the Conventional Commits format: `type(scope): description`.
- Choose the most appropriate type (`feat`, `fix`, `refactor`, `chore`, `docs`, `test`, `perf`, etc.).
- Omit the scope if it doesn't add meaningful context.
- Use imperative mood (e.g., "add" instead of "added").
- Keep the subject line under 72 characters, ideally under 50.
- Describe **what changed and why**, not implementation details.
- Prioritize the primary intent of the changes over minor modifications.
- Add a short body only when necessary to explain non-obvious changes.
- Avoid vague descriptions, unnecessary verbosity, and redundant details.

## Instructions

1. Inspect the staged Git diff (`git diff --cached`).
2. Identify the primary purpose of the changes.
3. Output **only the commit message**, without Markdown formatting, explanations, or code fences.
4. Do not execute the commit.
