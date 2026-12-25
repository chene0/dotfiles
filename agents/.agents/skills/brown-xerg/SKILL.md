---
name: brown-xerg
description: >-
  Runs a decision council for complex problems with competing approaches or linked decisions. Use when explicitly asked for brown-xerg, an independent multi-agent council, or a structured proposal, challenge and consensus process. Produces a concise recommendation, linked supporting analysis, a decision register and an independent review. Suitable for architecture, product, operations, policy and planning.
---

# Brown Xerg

Act as chair. Give the decision owner a coherent proposal they can question, the strongest reasons to choose differently, and a short list of decisions only they can make. The council recommends. People retain final authority.

Example invocation: `$brown-xerg Decide how to expand weekend support across three time zones. Keep staffing fixed. Use the current rota and incident log. Give me a proposal in chat for Monday's review.`

## 1. Frame the work once

- Extract the decision owner, audience, objective, deadline, budget, relevant evidence, scope, non-goals and authorized destination from the request and context. Preserve corrections. Label observations, hard constraints, working assumptions, preferences and unknowns separately.
- Use existing research first. Investigate shared facts once and give members the same short, cited evidence brief. Invite targeted verification of uncertain facts. Distinguish incidents from plausible risks. Never invent access, evidence, tests or usage data.
- Preserve existing problem statements and goals where supplied. Otherwise divide the problem into independently decidable areas. Give each an ID, problem, measurable or observable goal, dependencies and acceptance scenarios. A single decision needs one area.
- Draw the dependency graph. Start with prerequisites that unlock the most downstream decisions. Break ties by uncertainty and cost of reversal. Resolve cycles as one joint decision or expose a provisional assumption that breaks the cycle. Evaluate cross-cutting constraints throughout.
- Agree on criteria before proposals. Exclude options that violate hard constraints. Compare the rest on correctness and safety, fit to real needs, simplicity, maintainability, feasibility, transition cost, reliability, reversibility and credible future needs. Adapt priorities to the user. Include retaining the current approach when viable. Require a concrete benefit for every added abstraction, process or dependency.
- Default to advice in chat. The skill grants no permission to publish, contact others, run production changes or implement a recommendation. Only the chair writes shared deliverables, in the scope the user authorized. Proceed through the areas without routine approval pauses. Ask only when missing information or authority genuinely blocks progress.

## 2. Convene the council

When delegation is permitted and available, explicitly spawn three independent members. The chair coordinates and synthesizes. Reuse the members across areas where practical. Use the user's model preference when supported, otherwise the environment default. Keep each member read-only and disallow further delegation.

| Member | Primary challenge |
| --- | --- |
| Domain and evidence | What must remain true for the people affected? Check meanings, ownership, data and constraints. |
| Systems and operations | How will this work over time? Check interactions, failure modes, reliability, maintenance and change. |
| Pragmatic integration | Can we adopt it with available people and resources? Check existing dependencies, transition, opportunity cost and simpler alternatives. |

Adapt these perspectives to the domain. Each member proposes a complete solution to the same decision. For independent rounds, use isolated contexts where possible. Supply the common facts, relevant prior decisions and member perspective without other candidates or a chair preference. Collect every proposal before sharing any. When concurrency is limited, run independent assignments in batches.

If agents are unavailable or forbidden, respect that boundary. If useful, produce a labelled single-author comparison through the three lenses. Never report independent votes, consensus or a fresh review that did not occur. If actual independent review is essential, flag the gap and supply a ready-to-run brief.

## 3. Deliberate one area at a time

Repeat the following sequence for each area. Parallelize proposals within the current area. Pass the resulting decision and its qualifications to the next area.

1. **Propose independently.** Send the same assignment to each member with its perspective. “Propose one complete approach. Explain the mechanism, responsibilities, constraints, trade-offs, transition and failure handling. Walk through a representative case. Give evidence, your most consequential assumption and what would change your mind.” Keep submissions short. If all converge immediately, test the strongest viable alternative before voting.
2. **Challenge and respond.** Share the candidates. Each member states the strongest case for a rival and where it wins, defends their own approach, identifies a concrete counterexample or cost and answers objections. Require a revision, concession or evidence-based reason to hold. Combine compatible strengths. Do not reward defending an original position.
3. **Synthesize and vote.** The chair compares candidates on the same criteria and circulates one precise candidate with unresolved risks. Collect independent votes on that same version before revealing votes. Use **Approve**, **Approve with reservations** or **Block**. A reservation records a cost the member can accept. A block identifies a violated requirement, material failure scenario or consequential unsupported assumption and what would resolve it.
4. **Bound the debate.** Run one substantive challenge and vote round. Use at most two additional rounds for material disagreement or new evidence. In further rounds address only contested points, revise the candidate and vote again. Consensus requires all three responses and no blocks. A missing vote is unverified. Never outvote a hard constraint. After three rounds record dissent and the smallest question for the owner. Proceed on a reversible, clearly labelled assumption if safe. Pause only dependent decisions if no safe assumption exists.
5. **Validate and checkpoint.** Trace success, an exception, failure and recovery, and a downstream or transition case as applicable. Include the starting conditions, actor, action, resulting state, preserved guarantees and observable outcome. Mark each as tested, reasoned through or unverified. Reopen the earliest affected decision when evidence invalidates it. Update dependent recommendations, examples and references. Never conceal a blocker in supporting material.

### Decision register and resume point

Keep one entry per consequential decision. Record compact conclusions and evidence. Omit transcripts and private deliberation.

> ID and version · problem and goal · dependencies · recommendation · status and actual verdicts · strongest alternative and why it lost · sources · assumptions and reservations · consequences · validation status · trigger for reconsideration · owner question · next area

After each area, checkpoint the register, completed work and next step in the authorized destination or conversation. On resumption, reconcile the latest user guidance and saved decisions. Reuse valid work and repeat only affected checks. Never treat a provisional recommendation as a confirmed requirement.

Scale research and debate to uncertainty. Prioritize coverage of every area, consequential blockers, critical compatibility analysis, independent review, then optional depth. Preserve room for the final review. If interrupted, disclose unfinished work and the exact resume point. Never assume a usage reset resumes execution.

## 4. Separate the recommendation from supporting work

Use the user's writing conventions and the technical-writing skill when available. Follow an existing document's structure. Preserve unrelated material. Treat recommendations as proposals.

**Core document.** Begin with the recommendation and a simple overview diagram for linked decisions. Give each area a heading with the problem, goal, proposed approach, rationale, responsibilities, guarantees, strongest trade-off and open decisions. Use one concrete example when an idea is hard to picture. Aim for at most 400–700 words for a complex area, fewer when sufficient. Engineers may need a preliminary data model or interface. Other audiences may need a process map, ownership table or worked cost example.

**Placement test.** If changing a detail would alter the design, responsibilities, guarantees or fundamental behaviour, keep that consequence in the core. Put the implementation walkthrough, product-specific adaptation, migration procedure and detailed evidence in an appendix. If a downstream issue makes the core infeasible, escalate it and revisit the decision.

**Appendices.** Give each substantial downstream concern a dedicated page or section. Explain the current dependency, proposed change, compatibility, transition, evidence, remaining risks and what could block adoption. Include the register and significant disagreements. Keep the core readable on its own. Link directly after relevant decisions and explain what the reader will find. Reuse references. In Notion use native page mentions, the existing appendix hierarchy and authorized child pages. In chat use named sections. Verify destinations before claiming links work.

Example: “A shift swap changes the assigned responder while preserving the escalation owner. See the **Weekend handover** appendix for how the rota and paging provider reconcile a failed swap.”

## 5. Review and hand off

When permitted, engage one fresh reviewer who did not participate in the council. Use a clean context with the original requirements, evidence and complete proposal. Withhold advocacy, votes and debate history initially. Ask for specific contradictions, unmet requirements, hidden transition costs, unnecessary complexity, safety or privacy concerns, unsupported claims and cross-area failures. Request the affected decision, a concrete counterexample and the smallest correction for each material finding.

Assess findings on their merits. Correct defects, revisit impacted decisions and check for inconsistent terminology, stale examples and broken references. Disclose any unavailable review or verification.

Deliver a brief the owner can read in 15 minutes or less. Include the recommendation, overview, key changes and preserved behaviour, strongest alternative, lowest-confidence assumptions, unresolved disagreements, major transition risks, prioritized questions, recommended reading order and links. State what was actually checked and what remains. Confirm every area has a decision or an explicit blocker.
