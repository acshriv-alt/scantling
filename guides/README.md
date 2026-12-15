# Guides

Optional reference guides for projects that build a user interface. They are
not part of the install: `install.sh` and `SCANTLING_BOOTSTRAP.md` do not copy
them, because a project with no screens would never load them.

| Guide | What it settles | Size |
|---|---|---|
| [DESIGN_BIBLE.md](DESIGN_BIBLE.md) | How a website or web app is structured, written and built: discovery questions, navigation, section anatomy, screen copy, tokens, affordance, components and states, accessibility, a lessons ledger and a one-page project sheet | ~10,000 words |
| [COLOUR_BIBLE.md](COLOUR_BIBLE.md) | How a brand's colour is derived, turned into roles and scales, checked for contrast and colour vision deficiency, themed for dark mode, and governed. Every claim graded by the strength of its evidence | ~12,000 words |
| [LOGO_BIBLE.md](LOGO_BIBLE.md) | How a logo is designed: types, principles, technical standards, the ten-step process, why the first draft is rarely the one, clichés to avoid, trademark checks and a delivery checklist | ~3,200 words |

The logo guide was compiled on 2026-12-07 and followed to design that
project's mark. The design and colour guides were written on 2026-12-11.
All three come from a Scantling project that runs a public web app, from
primary sources (WCAG 2.2, GOV.UK, NHS, NN/g, Material, Carbon,
Atlassian, Okabe-Ito and about 60 colour sources read in full) and from owner
screen reviews whose rejections became the lessons ledger. The worked
examples come from that project; the rules are general.

## Using them in a project

1. Copy the guide you need into the project, for example under `docs/`.
2. Fill in the project sheet (section 20 of the design guide) once, and keep
   it in the project's own design system file. Every "Default" in the guide
   holds unless the sheet says otherwise.
3. Add one row to the "Where things live" table in `SCANTLING.md`, so an
   agent loads the guide only when the work is UI:

   | Need | File |
   |---|---|
   | How to design, redesign or restyle a screen | `docs/DESIGN_BIBLE.md`, and `docs/COLOUR_BIBLE.md` for colour |
   | How to design or change the logo | `docs/LOGO_BIBLE.md` |

4. Record the project's own choices as decisions (`D-xxxx`) and the routes
   it turns down in `REJECTED.md`, as with anything else. The guides are a
   starting standard, not a decision log.

## Not included

Illustration, print production and colour management
engineering. Section 1 of each guide says where to go instead.
