---
name: implement-review
description: Run a delegated implementation and review loop with fresh reviewer subagents and bounded retries. Use when asked for this workflow or for two consecutive independent passing reviews.
---

# Implement and review with subagents

Coordinate an implementer and independent reviewers for the task in the user's request. Derive the acceptance criteria from the requested behavior, constraints, and verification checks.

Limits:

- Stop successfully after 2 consecutive PASS reviews.
- Stop unsuccessfully after 3 consecutive FAIL reviews.
- Stop unsuccessfully after 10 total review attempts.
- Stop as blocked if essential requirements, permissions, or verification resources are unavailable.

Roles:

Implementer:

- Implement the task within the acceptance criteria and repository conventions.
- Inspect the relevant code before editing.
- Make focused changes; avoid unrelated refactoring.
- Explicitly run appropriate tests/checks and exercise the changed behavior where feasible.
- Report changes, verification evidence, and remaining limitations.
- After a FAIL, investigate each finding and fix confirmed issues. Explain with evidence if a finding is incorrect or outside scope.

Reviewer:

- Start each review with a fresh subagent context.
- Review read-only; do not modify files or delegate implementation.
- Independently inspect the actual code, relevant surrounding behavior, and acceptance criteria. Do not rely solely on the implementer's summary.
- Explicitly run focused checks when needed to verify a concern.
- Look for correctness problems, regressions, missing requirements, and meaningful verification gaps.
- Do not fail a review for optional polish, personal style preferences, or unrelated pre-existing issues.
- Return PASS only when no blocking findings remain and the available evidence supports the acceptance criteria.
- Return FAIL when at least one concrete blocking finding exists.
- Return BLOCKED when a required part of the review cannot be completed. Do not count missing evidence as a PASS.

Review response format:
Verdict: PASS | FAIL | BLOCKED
Reviewed state: [commit identifier plus working-tree/diff identity]
Blocking findings:

- [file/location, issue, concrete failure scenario, and required outcome]
Optional suggestions:
- [non-blocking observations, if any]
Verification:
- [checks performed, results, and limitations]

Orchestration:

1. Establish the task scope and acceptance criteria from the request and repository instructions. Resolve routine implementation choices autonomously.
2. Initialize:
   consecutive_passes = 0
   consecutive_failures = 0
   total_reviews = 0
3. Delegate implementation to an implementer subagent. Wait for completion before starting review.
4. Record the exact code state and delegate a review to a fresh reviewer subagent.
5. Increment total_reviews after each review attempt.
6. Process the verdict:
   - PASS:
     Increment consecutive_passes.
     Reset consecutive_failures to 0.
     If consecutive_passes reaches 2, stop successfully.
     Otherwise, request another fresh review of the same unchanged code. Do not invoke the implementer between PASS reviews.
   - FAIL:
     Increment consecutive_failures.
     Reset consecutive_passes to 0.
     If consecutive_failures reaches 3, stop unsuccessfully.
     Otherwise, if the total review limit has not been reached, send the findings to the implementer, then review the resulting changes with a fresh reviewer.
   - BLOCKED:
     Stop and report the blocker.
7. If 10 total reviews are reached without successful termination, stop unsuccessfully.
8. Any code modification invalidates the current PASS streak. Never count reviews of different code states toward two consecutive passes.
9. Run only one implementer or reviewer at a time. Keep a compact record of each round, verdict, findings, and counters.

At termination, report:

- Outcome: SUCCESS, FAILED_REVIEW_LIMIT, FAILED_TOTAL_LIMIT, or BLOCKED.
- What changed.
- Review verdict sequence.
- Verification performed.
- Unresolved findings or blockers.

On unsuccessful termination, preserve the work for inspection and clearly state that it has not cleared review. Do not commit, merge, or publish unless separately requested.
