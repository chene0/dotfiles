---
name: restack
description: Resolve conflicts and finish a GitHub Stack restack that is already paused for conflict resolution. Use when asked to continue the restack locally with gh stack.
---

# Resolve GitHub Stack Restack Conflicts

A GitHub Stack restack is currently in progress and paused at the first merge conflict.

Your task is to resolve all remaining conflicts and complete the restack, while accounting for potential silent breaking changes introduced by upstack dependencies.

## Constraints

- **Use only `gh stack` commands** to manage and advance the restack.
- The **only permitted Git operation** is staging resolved files (e.g., `git add`).
- Do not use Git commands for rebasing, merging, committing, resetting, checking out branches, or otherwise manipulating repository state.
- **Do not push to remote** under any circumstances.
- Do not abort or restart the restack.

## Instructions

### 1. Review Existing Investigation

Before resolving conflicts, check whether a recent investigation or analysis exists concerning **silent breaking changes across the stack**.

These are changes that may introduce behavioral incompatibilities or regressions in upstack branches without producing explicit merge conflicts.

If such an investigation exists:

- Review its findings and identify affected branches, files, and dependencies.
- Track potential breaking changes throughout the restack.
- Distinguish confirmed issues from speculative risks.
- Do not repeat an investigation unnecessarily if its findings are already available.

If no relevant investigation exists, proceed with the restack normally.

### 2. Resolve Merge Conflicts

1. Inspect the current conflict and relevant surrounding code.
2. Resolve conflicts while preserving the intended behavior of both changes wherever applicable.
3. Stage resolved files using `git add`.
4. Continue the restack using the appropriate `gh stack` command.
5. Repeat until the entire restack completes successfully.

### 3. Account for Silent Breaking Changes

Throughout the restack, keep the investigation's findings in mind.

When encountering an appropriate merge conflict:

- Determine whether the conflict presents a natural opportunity to address a previously identified silent breaking change.
- Apply the necessary fix **only if it is directly relevant to the conflicting code or its immediate dependencies**.
- Preserve the original intent of the affected branches.
- Avoid introducing unrelated changes or expanding the scope of the conflict resolution.
- Track which investigated issues were addressed and which remain outstanding.

**Do not manufacture conflicts or introduce unrelated modifications solely to address silent breaking changes.**

If an issue cannot be appropriately addressed during an existing conflict, defer it for the final audit rather than forcing a fix.

### 4. Verify Completion

Once the restack finishes:

1. Verify that the restack completed successfully and no unresolved conflicts remain.
2. Review the investigation's original findings against the resulting stack.
3. Determine which silent breaking changes were resolved, remain outstanding, or are no longer applicable.
4. Do not push any changes to remote.

## Guidelines

- Prefer minimal, targeted conflict resolutions.
- Preserve changes from both sides unless they are incompatible or superseded.
- Do not blindly accept either side of a conflict.
- Prioritize correctness over mechanically completing the restack.
- Inspect surrounding implementation and commit context when the correct resolution is ambiguous.
- Avoid speculative fixes without a concrete failure scenario.
- If a conflict cannot be resolved confidently, stop and report the blocker rather than guessing.
- Never use a command that implicitly pushes or publishes changes.

## Final Output

Provide a concise audit with the following sections:

### Restack Status

- Whether the restack completed successfully.
- Confirmation that no changes were pushed to remote.

### Merge Conflicts Resolved

For each significant resolution:

- Affected branch and files.
- Nature of the conflict.
- How it was resolved.

### Silent Breaking Changes — Addressed

For each issue:

- Original finding from the investigation.
- Where and how it was addressed.
- Why the resolution is sufficient.

### Silent Breaking Changes — Outstanding

For each remaining issue:

- Affected branch and files.
- Description of the potential breaking change.
- Recommended follow-up.
- Reason it was not addressed during the restack.

### Final Assessment

Summarize the remaining risks and whether the resulting stack requires further attention.

If no prior investigation was found, explicitly state that the silent breaking change audit was limited to issues observed during conflict resolution.

**Do not claim an issue is fixed unless its resolution has been verified.**
