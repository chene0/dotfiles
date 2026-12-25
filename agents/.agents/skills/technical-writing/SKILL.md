---
name: technical-writing
description: Draft, revise, and review engineering specs, RFCs, design docs, ADRs, tickets, PR descriptions, and handoffs. Use when writing for technical readers, tightening dense prose, organizing large documents, or separating product behaviour, architectural decisions, and implementation instructions while preserving technical meaning.
---

# Technical writing

Identify the reader and the question they need answered. Lead with the answer, decision, or open question. Keep the author's terminology, voice, and required template.

## Identify intent before choosing structure

Group material by the problem it addresses. Use these questions silently to understand what each claim contributes. **Never turn the list into a required outline or give every intent its own heading.** Use only the distinctions supported by the material.

| Intent | Reader's question |
| --- | --- |
| Context | What happens today? |
| Problem | Where does that fall short? |
| Motivation | Why does it matter, and to whom? |
| Goal | What outcome are we pursuing? |
| Non-goal | What is deliberately out of scope? |
| Constraint | What limits the available choices? |
| Assumption | What are we treating as true without confirmation? |
| Product behaviour | What does a user or caller observe, and under what conditions? |
| Requirement | What must the system guarantee? |
| Architecture | Which components own which responsibilities and data? |
| Runtime behaviour | How do those components interact during a specific operation? |
| Decision | Which approach did we choose? |
| Rationale | What made that approach preferable? |
| Alternative | What other approach did we consider? |
| Trade-off | What cost or limitation do we accept in exchange for a benefit? |
| Risk | What could go wrong? |
| Mitigation | How can we reduce the likelihood or impact? |
| Implementation | What concrete changes should an engineer make? |
| Verification | What evidence would show that the change works? |
| Open question | What still needs a decision or investigation? |

## Choose the lightest structure that keeps the meaning clear

Give each paragraph one central point. An intent change is a cue to check readability. Split when a reader would want to find, challenge, change, or verify a claim independently.

- **Keep connected claims together.** Pair a decision with a short reason, a rule with its exception, or a risk with its mitigation. A claim can serve several purposes. State it once.
- **Start a new paragraph** when the focus shifts between observable behaviour, internal design, and instructions to the engineer. Readers should be able to skip the implementation and still understand the contract.
- **Use a list** when several independent reasons, cases, or steps compete for attention. Keep the shared premise in the lead-in.
- **Add a heading** when it helps someone navigate to a distinct topic or review a substantial argument. Prefer the topic or decision as the heading. Avoid a succession of one-line sections or bold labels that recreate the taxonomy.

When revising, move individual claims before tightening the prose. Preserve the difference between a constraint and an assumption, an accepted cost and a potential failure, or a requirement and a suggested implementation. Leave implementation choices open where the source does.

## Examples

Keep a short decision intact.

> We chose Redis because it supports native key expiration.

For a longer passage, keep the related claims under one topic and separate the engineering steps.

### Display names

A new directory profile starts with the attendee’s registration name. After creation, editing either name leaves the other unchanged.

The directory owns the display name because the two names can legitimately differ. The profile service copies the name once at creation and keeps no live link to the registration field.

Add `display_name` to `profiles`, populate it during profile creation, and update the profile mutation to write to that column.

## Make long documents easy to scan

- Start with the shared problem and the decisions readers need to review. Give independently reviewable problems descriptive headings. Keep local context and design under the relevant heading.
- State shared constraints once. Link back where they affect a decision. Move lengthy evidence, traces, and worked examples to an appendix when readers can evaluate the decision without them.
- Use bullets for independent points, numbered lists for ordered steps, and tables for comparisons along common dimensions. Keep list items parallel.
- Name the actor and action. Cut throat-clearing, repeated conclusions, and vague claims. Replace a vague claim with a concrete fact only when the source supports it.

## Check the result

Read the headings and opening sentences in order. Remove labels that merely repeat the next sentence. Can a reviewer find the proposal and its consequences? Can a reader understand the behaviour without following code changes? Can an implementer distinguish required outcomes from suggested mechanisms?

Compare the revision with the source. Preserve conditions, numbers, exceptions, dependencies, identifiers, and the force of words such as *must*, *may*, and *should*. Keep current behaviour, proposals, accepted decisions, and unresolved questions distinct. Flag contradictions instead of silently resolving them.

For a review, point to the specific passage, identify the questions it mixes, and show a focused rewrite. For a drafting or editing request, deliver the text directly and flag only material uncertainties.
