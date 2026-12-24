---
name: investigate-restack
description: Investigate silent breaking changes across a GitHub Stack in read-only mode. Use when asked to trace downstack changes that could break upstack behavior and prepare findings for a restack.
---

# Investigate Silent Breaking Changes Across GitHub Stack

Investigate the current GitHub Stack for **silent breaking changes** introduced by changes in downstack branches that may invalidate assumptions or behavior in upstack branches without producing explicit merge conflicts.

This is a **read-only investigation**. Do not modify files, resolve conflicts, restack, commit, or push.

## Objectives

- Identify semantic incompatibilities between downstack and upstack changes.
- Detect regressions that Git's textual merge conflict detection would not catch.
- Produce an actionable investigation report that can inform a subsequent restack and conflict-resolution process.

## Instructions

### 1. Understand the Stack

1. Inspect the current stack structure using `gh stack` commands.
2. Identify the ordering and dependencies between branches.
3. Review the changes introduced by each branch relative to its parent.
4. Understand the intended behavior and purpose of each branch.

Focus on **how changes in earlier branches affect assumptions made by later branches**, rather than reviewing each branch independently.

### 2. Investigate Cross-Branch Compatibility

Analyze the stack from bottom to top, looking for silent breaking changes such as:

- **Changed interfaces:** Modified function signatures, return types, APIs, or component contracts that upstack code still relies on.
- **Behavioral changes:** Existing interfaces whose semantics have changed without corresponding updates to consumers.
- **Data model changes:** Modified schemas, fields, types, or relationships that invalidate upstack assumptions.
- **Control-flow changes:** New or removed execution paths that bypass or invalidate upstack logic.
- **State and lifecycle changes:** Modified initialization, cleanup, caching, or state management behavior.
- **Removed or superseded functionality:** Upstack implementations that depend on logic replaced or removed downstack.
- **Conflicting assumptions:** Individually valid changes that become incompatible when combined.

Pay particular attention to changes in different files that are logically coupled but would not generate textual merge conflicts.

### 3. Validate Potential Findings

For each suspected issue:

1. Trace the relevant dependency from the downstack change to its upstack consumer.
2. Inspect surrounding code to understand the expected behavior.
3. Establish a concrete failure scenario or explain the violated invariant.
4. Determine whether another change in the stack already addresses the issue.
5. Distinguish confirmed breaking changes from plausible but unverified risks.

Do not report speculative issues without supporting evidence.

Where practical, use existing tests or non-mutating verification methods to validate findings. Do not modify the repository or generate persistent files.

### 4. Assess Restack Implications

For each validated finding, determine:

- Which downstack change introduces the incompatibility.
- Which upstack branch or implementation is affected.
- Whether the issue is likely to produce an explicit merge conflict.
- Whether it could be naturally addressed during conflict resolution.
- What changes would be necessary to restore compatibility.

**Do not assume an issue will be caught by Git simply because the affected files overlap.**

Prioritize issues that are unlikely to surface as merge conflicts.

## Guidelines

- This is an investigation, **not an implementation task**.
- Do not modify files or repository state.
- Do not initiate or continue a restack.
- Do not commit, push, or change branches.
- Prefer concrete execution paths and dependency tracing over broad speculation.
- Avoid reporting unrelated pre-existing issues.
- Do not duplicate findings that share the same underlying cause.
- Be thorough in analysis but concise in reporting.
- If parts of the stack cannot be inspected, explicitly document the limitations.

## Final Output

Produce an investigation report with the following structure.

### Stack Overview

Briefly summarize the branches, their ordering, and their relevant dependencies.

### Confirmed Silent Breaking Changes

For each finding, provide:

- **ID:** Stable identifier (e.g., `SBC-001`) for reference during restacking.
- **Severity:** P0 / P1 / P2 / P3.
- **Introduced by:** Downstack branch and relevant code.
- **Affected:** Upstack branch and relevant code.
- **Issue:** Explanation of the incompatibility.
- **Failure scenario:** Concrete explanation of how the issue manifests.
- **Recommended fix:** Minimal change needed to restore compatibility.
- **Restack opportunity:** Whether the fix could naturally be incorporated into a merge conflict, or should be handled separately.

Order findings by severity.

### Potential Risks Requiring Verification

List credible but unconfirmed incompatibilities separately, including what additional evidence would be needed.

### Restack Handoff

Provide a concise, actionable checklist of findings for the subsequent restack agent.

For each item, specify:

- Finding ID.
- Affected branch and files.
- Required adjustment.
- Whether to address opportunistically during a relevant merge conflict or defer until after the restack.

### Final Assessment

Summarize the overall cross-branch compatibility risk and the highest-priority issues.

If no actionable issues are identified, explicitly state **"No confirmed silent breaking changes found."**

Do not equate an absence of findings with proof that the stack is free of regressions.
