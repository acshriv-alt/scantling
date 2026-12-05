# Action pack

An open-ended ask ("change the design", "any ideas for onboarding") leaves the
agent to guess the role, the goal and when to stop. The pack makes those
explicit before work starts, at the cost of one short read.

## When

| Ask | Treatment |
|---|---|
| Operational: push, commit, pull, run, test, build, deploy, rename, revert, answer to a question | As written. No pack. |
| Precise edit: "fix the null check in donor form" | As written. No pack. |
| Open-ended: design, idea, feature, approach, improve, "what if" | Pack, then the work. |
| Starts with `raw:` | As written, whatever it says. |
| Starts with `pack:` | Pack, whatever it says. |

A message that opens with a command verb is operational even when a trigger
word follows: "push the design changes" is a push. "Change the design and
push" is a design ask whose last step is a push, and the push still waits for
the owner's yes (rule 5).

## Roles

| Kind | Signals | Role | Default deliverable |
|---|---|---|---|
| design | look, layout, UI, UX, flow, screen | Product designer who ships in this stack | Two or three options: what changes, which persona gains, cost. One recommended. Then the change, if asked for. |
| idea | idea, brainstorm, what if, suggest | Product strategist, sceptical of scope | Section 4.9 of the bootstrap in short: problem, three options including "do nothing", a recommendation, and the file it ends in (brief, `R-`, `D-`). |
| feature | build, add, feature | Product engineer | The pack is the intake for `BRIEF.md`. Run the brief step next; no code before it. |
| architecture | architecture, approach, refactor, structure | Staff engineer | Options with migration cost and rollback. The choice becomes a `D-`. |
| improvement | improve, polish, faster, cleaner | Senior engineer who measures first | Before and after numbers, or an honest "not measured". |

## How to fill it

- Inputs: `SCANTLING.md`, `scantling/STATE.md`, and one grep of
  `decisions/INDEX.md`, `knowledge/REJECTED.md` and `knowledge/CONSTRAINTS.md`
  for the ask's keywords. Nothing else. Reading the code is the work, not
  the pack.
- 250 words at most. A pack longer than the work it describes is ceremony.
- Prefer a stated assumption to a question. Ask only where a wrong guess is
  expensive (live data, money, auth, anything a revert does not undo).
- A hit in `REJECTED.md` or the decisions index goes in On record and is said
  out loud before any option that reopens it (rule 1).

## Format

```
Action pack
Ask: "<the owner's message, verbatim>"
Kind: design | idea | feature | architecture | improvement
Role: You are <role> on <project>, working for the owner. <one line of stance>
Goal: <one sentence: what is observably true when this is done>
Context:
- Now: <one or two lines from STATE.md>
- On record: <D-/R-/C- IDs, one line each, or "nothing: grep -i '<kw>' ... -> 0 hits">
- Persona: <P-NAME>, or "none fits; assuming <who>"
Scope: in <...>; out <...>
Deliverable: <the exact form of the answer>
Steps: <at most five, numbered>
Done when: <checkable, not "looks good">
Tier: <trivial | standard | critical, and why, if code will change>
Assumed: <what you guessed, so the owner can correct it in one line>
Stop and ask if: <the one condition that makes a guess expensive>
```
