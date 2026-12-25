# Council protocol

The council is five voices that challenge a proposal. **Gate 1** asks whether
this is the right thing, on the brief. **Gate 2** asks whether it was built
right, on the diff.

The council exists to find the reason this will fail in the real world
before a real person does. It is not a style review.

It is also the most expensive thing Scantling does, so it is priced.

## Cost by tier

The gates a change pays for are set by the tier its commit declares (see
`SCANTLING.md` rule 3), not by the directory the change lands in.

| Tier | Gate 1 | Gate 2 | Form |
|---|---|---|---|
| `trivial` | none | none | The `Tier-reason:` line is the whole record |
| `standard` | optional: run it solo when the brief has open questions | only on a critical path | Solo: one agent, five voices in sequence |
| `critical` | required, before any code | required | Full: five independent reasoners |

`SCANTLING_GATE1_MIN_TIER` sets where the hook starts demanding Gate 1. At
`critical` (the default from 2.2) the brief is enough to commit standard
work. A hook can only check at commit time, so demanding Gate 1 there for
standard work got it run after the code existed, to satisfy the hook. That
is ceremony, not a gate.

A tier is a claim about blast radius, not line count. Two things follow:

- A one line change to a live column is `critical` and buys the full council.
- A 400 line deletion of code nothing calls is `trivial` and buys nothing.
  Paying for a council there does not make it safer. It teaches the next
  session that the council is a tax to be routed around, and that is how the
  audit trail dies.

## Evidence first, then judgement

**The voices do not read the repository.** Before any voice speaks, one agent
runs a single evidence pass and writes `EVIDENCE.md` into the feature folder
from `scantling/templates/EVIDENCE.md`. Every line in it is a command and what the
command printed. No judgement, no recommendation, no prose.

The voices then reason over `EVIDENCE.md`, the brief, and the previous gate's
verdict. Nothing else.

Five independent *judgements* is the point of the council. Five independent
*reads of the same files* is waste, and because it is structural it recurs on
every gate of every feature forever. One measured Gate 1 pass cost 322,122
tokens, three voices independently reported the same defect, and a single
`grep -rn` surfaced it for about 1,200. The finding was worth having. The
mechanism was not.

If a voice needs a fact the sheet lacks, it writes one line:

```
Evidence gap: <the question>, answerable by <the command>
```

The chair runs those commands once, appends the answers to `EVIDENCE.md`, and
restarts the voices. This happens at most once per gate. A voice never goes
reading on its own, and a gate never stalls on a missing fact.

## Voices

Default personas live in `scantling/council/personas/`. A project may add a
sixth or replace `domain.md`. Never fewer than four.

| Voice | Asks |
|---|---|
| User | Will the real persona, in their worst realistic moment, get the outcome? |
| Adversary | How do I abuse, spoof, spam, leak or break this? |
| Operator | What does this cost, what breaks at 10x, who is paged, is there a runbook? |
| Skeptic | Does this need to exist? What is the simplest thing that gets 80%? What did we already reject? |
| Domain | Which law, standard, or domain practice does this touch? Who must we not embarrass? |

## How to run it

**Solo form** (tier `standard`): one agent plays the five voices in sequence
over `EVIDENCE.md` and the brief. Still five distinct questions, still the
mandatory list below, one pass.

**Full form** (tier `critical`): if the runtime has subagents, give each voice
exactly its persona file, `EVIDENCE.md`, the brief, and the mandatory
questions. Give it nothing else, and do not give it repository access. Then
synthesise.

Record which form ran, under the date line of the verdict file:

```
Form: solo | full (five subagents)
```

The constraints, rejections and scenarios a voice needs are quoted in
`EVIDENCE.md` by the evidence pass. That is what the sheet is for.

Token cap: each voice at most 150 words. Chair synthesis at most 200 words.
Quality comes from specificity, not length.

## Gate 1 (brief) mandatory questions

1. User: walk the one scenario on the worst device and network in
   `PERSONAS.md`. Where does it break?
2. Adversary: what is the cheapest abuse? What personal data is newly exposed?
3. Operator: cost per use, cost at 10x, what new thing can page us at 3 am?
4. Skeptic: cite any `R-` or `D-` that already covers this. Name the simpler
   alternative. Is the success metric measurable today?
5. Domain: what rule, law or convention applies? What does the incumbent do?
6. **Pre-mortem (all voices)**: it is 90 days after ship and this failed.
   Each voice gives the one most likely cause.

## Gate 2 (diff) mandatory questions

1. User: run every scenario the brief listed, by reading the code path. Which
   are not actually covered?
2. Adversary: new endpoints, new inputs, new data flows. Auth, validation,
   rate limits, PII in logs or push bodies.
3. Operator: bundle size delta, new dependencies, new cron or background
   work, migrations and their rollback, what the audit entry must prove.
4. Skeptic: scope creep against the brief's non-goals. Dead code. Duplicated
   logic that already exists in the repo.
5. Domain: copy and behaviour still correct against the standard cited in
   Gate 1?

## Verdict format (write to COUNCIL-1.md or COUNCIL-2.md)

Use `scantling/templates/COUNCIL.md`. The chair line must be exactly one of:

- `Verdict: PROCEED`
- `Verdict: PROCEED WITH CHANGES` followed by a numbered list. Each change is
  a required edit to the brief or the diff, not a suggestion.
- `Verdict: REWORK` with the two or three reasons. Return to brief or code.
- `Verdict: REJECT` with the reason. Add an `R-` entry to REJECTED.md.

The commit-msg hook accepts `[F-xxxx]` commits at the Gate 1 tier only when
`COUNCIL-1.md` contains a `Verdict: PROCEED` line (with or without changes).
The pre-push hook accepts critical work on a protected branch only when the
audit entry says `Gate 2: PROCEED` (with or without changes).

A rerun after REWORK replaces the verdict file; it does not add
`COUNCIL-1-RETHINK.md` beside it. Git keeps the earlier round. Record the round
under the date line:

```
Round: 2 of 2
```

## Stop rule

A gate, or any review a project adds, that fails twice is not run a third
time. After the second failed round, write one line under the verdict and
in `STATE.md` under Blocked, then stop:

```
Escalated: <what keeps failing, in one sentence>. Options: <fix X> | <cut scope to Y> | <drop it (R-)>
```

The owner picks. A loop that keeps rerunning reviewers on the same defect
costs a full panel each round and teaches nothing the second round did not.

## Review seats a project adds

Projects often add seats of their own beyond the council (a code reviewer
that runs the work, a visual reviewer). Price them the way the council is
priced:

- A seat that runs the work, or looks at the rendered result, is worth an
  independent agent. It finds what a player or user would hit.
- A seat that checks documents against rules (cited IDs, scenario
  formatting, a decision per token) runs inline as a checklist in the main
  session, or not at all. Anything a hook already enforces (tag, tier, em
  dash, append-only) is deleted from every checklist.
- A secrets or personal-data check belongs in a pre-push scan, not in a
  reviewer's reading.

## Reality check rule (at the merge gate, not at Gate 1)

For any feature the brief estimates at more than two days of work, one real
person matching the persona must be asked about the scenario, and their answer
quoted in the brief under "Prior art". Agents cannot do this step. Ask the
owner.

**It does not block Gate 1 and it does not block building.** It blocks the
push to a protected branch, which is the moment the feature reaches users.
That is the only moment at which the answer actually matters, and it gives the
owner the whole build window to find someone to ask.

The audit entry carries the line when there is one; below the audit tier
it goes in a commit message in the push. The pre-push hook requires it for
feature work at `standard` or above. Under two days of work, write
`Reality-check: N/A: under two days of work`.

```
Reality-check: P-PRIYA, asked 2026-09-12: "I never open the app on data, only wifi at home"
Reality-check: waived: no donor reachable before the release window (AS-006)
```

A waiver writes an `AS-` entry in `ASSUMPTIONS.md` naming what is now believed
without evidence, and who could confirm it.

**A waiver may not cite an earlier waiver as its reason.** "We waived this
last time" is not a reason, it is a habit forming, and a rule waived every
time it fires is not a gate but a paperwork generator that teaches the next
session that waiving is normal.

If three consecutive features waive it, the rule is not working. Something
real is wrong: the personas are invented, or nobody on the project can
actually reach a user. Record that as a `D-` and either fix the personas or
remove the rule. Do not keep waiving it.

## Every demanded change is tracked

Each `PROCEED WITH CHANGES` item gets a checkbox in the verdict file. Gate 2
begins by confirming every Gate 1 checkbox is ticked with a commit reference.
