---
name: readable-newlines
description: Use for every code edit and code review. Check blank-line placement so related statements stay together and distinct logical steps are easy to scan.
---

# Readable Newlines

Always consider newline usage while writing or reviewing code, even when spacing is not the main task.

- Use one blank line between distinct logical steps: fetching data, checking a guard, deriving values, persisting changes, triggering side effects, and returning a result.
- Separate a nontrivial declaration or completed block from the next independent operation. Keep a short declaration and its immediate guard together when they read as one unit.
- Group related React state, hooks, handlers, and rendered sections; separate independent groups when it improves scanning.
- Do not add a blank line after every statement, split tightly related declarations arbitrarily, or stack multiple empty lines.
- Follow nearby conventions and preserve intentional compactness. Never insert whitespace into strings, templates, or JSX where it changes output.
- Apply this judgment to code being added or changed. In a PR readability pass, focus on PR-added blocks; avoid unrelated reformatting and generated files.
- Before finishing an edit, check the touched blocks for meaningful visual grouping. Do not run a formatter merely to add blank lines.

```ts
const record = await loadRecord(id)
if (!record) {
  throw new Error("Record not found")
}

const changes = parseChanges(input)
const updated = await saveRecord(record.id, changes)

await publishUpdate(updated)

return updated
```
