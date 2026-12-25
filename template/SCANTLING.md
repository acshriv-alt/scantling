# {{PROJECT_NAME}}: Scantling entry point

Read this file at the start of every session. Then read `scantling/STATE.md`
(about 400 words). Then read only the **current** gate file of whatever is
in flight, not the whole feature folder: closed gates are history and stay
closed. Nothing else is loaded by default. Open other files when the work
needs them.

## Hard rules

1. **Search before you propose.** Before suggesting any design, grep
   `scantling/decisions/INDEX.md` and `scantling/knowledge/REJECTED.md` for the topic.
   If it was decided or rejected, say so and cite the ID. Reopen only with new
   evidence, recorded in a new decision that supersedes the old one.
2. **Every commit carries a tag**: `[F-0001]` for feature work, `[fix]`,
   `[hotfix]`, `[chore]`, `[docs]`, `[scantling]`. The commit-msg hook enforces it.
3. **Every commit that touches code declares a risk tier** in the body:

   ```
   Tier: trivial | standard | critical
   ```

   | Tier | Means | Costs |
   |---|---|---|
   | `trivial` | No persona sees a difference. One revert undoes it completely, with no data effect. | Nothing but the tier line |
   | `standard` | A persona notices. No irreversible data, money or auth effect. | Scenario; a feature also needs its brief |
   | `critical` | Live data, money, auth, personal data, or anything a revert does not undo. | Scenario, both gates, full council, audit entry |

   The tier is a claim about **blast radius, not diff size**. Dropping a table
   no code reads is `trivial` at any line count. Altering a column live rows
   depend on is `critical` at one line.

   Paths set a floor (`scantling/config.sh`). Declaring below the floor is allowed
   and costs one line of evidence:

   ```
   Tier: trivial
   Tier-reason: drops donor_import_tmp; grep -rn donor_import_tmp app lib -> 0 hits
   ```

   That line is the point. A regex knows where a change landed; it cannot know
   what depends on it. A signed claim with its evidence can be audited later.
   An inference cannot.
4. **Code at tier `standard` or above ships with a scenario**, in the area
   file the coverage map names (`scantling/scenarios/areas/AREA.md`). Code that
   matches no area must be mapped into `scantling/scenarios/SCENARIOS.md` in the
   same commit. Waive with `SCANTLING_WAIVE_SCENARIOS=1` plus a `Waiver:` line.
5. **Critical work and release tags carry an audit entry** in
   `scantling/audits/AUDIT-LOG.md`, with `Gate 2: PROCEED` for a protected
   branch. Below that the commit messages and the checks are the record.
   Feature work reaching a protected branch needs a `Reality-check:` line.
   Pre-push enforces it. **Always** stop after committing and ask the owner
   before any push, at every tier.
6. **One system of record.** Anything Scantling covers is written in `scantling/` and
   nowhere else. `scantling/knowledge/SOURCES.md` lists every older tracking file
   and whether it was replaced, kept or deferred. Archived files are never
   edited and the hook refuses to stage them.
7. **Absolute dates only** (`2026-09-11`), never "yesterday" or "last week".
8. **Evidence, not claims.** An audit entry says what command ran and what it
   printed, not "tests pass".
9. **Append-only files** (`AUDIT-LOG.md`, `REJECTED.md`, decision records) are
   never edited in place. Correct with a new entry that references the old
   one. They are archived per release, never rewritten.
10. **Open-ended asks get an action pack first.** An ask to change a design,
    share ideas or build a feature is expanded into a pack (role, goal,
    context, scope, deliverable, done-when) from
    `scantling/templates/ACTION-PACK.md`, shown, then carried out. Operational
    asks (push, commit, run the tests) are done as written. `raw:` skips the
    pack for one message, `pack:` forces it.
11. **A `D-` is for a real choice between options.** Adjusting a decision
    inside its own spirit (one more colour token) is a `Note: ... (D-0024)`
    line in the gate file and commit body, not a new record.

## Feature lifecycle

```
idea -> check REJECTED + decisions -> F-xxxx/BRIEF.md -> declare the tier
     -> one evidence pass (EVIDENCE.md: commands and output, no judgement)
     -> critical only: evidence pass, then Gate 1 council, BEFORE any code
     -> decisions logged -> scenarios written first
     -> code, commits tagged [F-xxxx] with a Tier line
     -> critical only: Gate 2 council on the diff, then an audit entry
     -> Reality-check line (protected branch) -> owner approves -> push
     -> +14 days: OUTCOME.md -> feeds REJECTED / decisions / constraints
```

Bug fixes (`[fix]`) skip Gate 1. They need a scenario at tier `standard` and
above. A fix at tier `critical` needs Gate 2 and an audit entry. Any gate or
review that fails twice goes to the owner, never a third round.

## Session protocol

- **Start**: read this file, `scantling/STATE.md`, and the current gate file only.
- **During**: log decisions the moment they are made, not at the end.
- **End**: rewrite `scantling/STATE.md` (Now, In flight, Next, Blocked, Last
  session), once per session, not per push, in about 400 words (hard cap
  800). Add to `BACKLOG.md` anything found but not fixed.
- **Weekly**: when `ratio.sh` (run by pre-push) says the last 7 days were
  above 1:1, make one of the cuts it lists and record it as a `D-`.

## Where things live

| Need | File |
|---|---|
| What is the current state | `scantling/STATE.md` |
| Why we did X | `scantling/decisions/INDEX.md` then the `D-` file |
| Why we did not do Y | `scantling/knowledge/REJECTED.md` |
| Real-world limits we already hit | `scantling/knowledge/CONSTRAINTS.md` |
| What we believe but have not proven | `scantling/knowledge/ASSUMPTIONS.md` |
| Which file owns which fact | `scantling/knowledge/SOURCES.md` |
| Who uses this and in what conditions | `scantling/scenarios/PERSONAS.md` |
| What must keep working | `scantling/scenarios/SCENARIOS.md`, then the area file |
| What was checked before each push | `scantling/audits/AUDIT-LOG.md` |
| How to challenge an idea or a diff | `scantling/council/COUNCIL.md` |
| Bugs and backlog | `scantling/BACKLOG.md` |
| Release notes | `scantling/CHANGELOG.md` |
| What broke and why | `scantling/incidents/` |
| How to run recurring ops | `scantling/runbooks/` |
| Whether Scantling is still worth it | `sh scantling/tools/ratio.sh` |
| How to expand an open-ended ask | `scantling/templates/ACTION-PACK.md` |

## Project specifics

{{PROJECT_SPECIFIC_RULES: stack, branch model, domain rules, the two or three
things a new agent always gets wrong here. Keep under 20 lines. Link to longer
docs instead of inlining them.}}
