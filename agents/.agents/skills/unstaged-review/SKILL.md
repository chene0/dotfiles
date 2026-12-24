---
name: unstaged-review
description: Review the unstaged Git diff for actionable correctness, regression, maintainability, security, or performance issues. Use when asked to review unstaged changes.
---

# Review Unstaged Changes

Review the current unstaged Git diff (`git diff`) for correctness, maintainability, and potential issues.

## Review Guidelines

- **Correctness:** Identify bugs, logical errors, broken assumptions, and unintended behavior.
- **Edge Cases:** Look for missing validation, unhandled failures, and boundary conditions.
- **Regressions:** Check whether changes could break existing functionality or contracts.
- **Maintainability:** Flag unnecessary complexity, duplication, or inconsistencies with existing patterns.
- **Security & Performance:** Identify meaningful vulnerabilities, inefficiencies, or resource leaks.

## Instructions

1. Inspect the unstaged diff using `git diff`.
2. Read surrounding code and related files as needed to understand the changes and their context.
3. Focus on **actionable issues introduced by the diff**, not pre-existing problems.
4. Prioritize substantive issues over stylistic preferences.
5. Do not speculate about problems without a plausible failure scenario.
6. Do not modify any files.

## Output Format

For each finding, provide:

- **Severity:** P0, P1, P2, P3
- **Location:** File and relevant line number(s)
- **Issue:** Concise explanation of the problem

Order findings by severity.

If no actionable issues are found, respond with **"No actionable issues found."**

Keep the review concise and avoid unnecessary commentary.
