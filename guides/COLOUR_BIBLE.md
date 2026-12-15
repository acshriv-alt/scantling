# The Colour Bible

*How a new brand imagines, derives, builds, tests and governs its colours, and the type
that goes with them. Version 1.0, 11 December 2026.*

Written for any agent or designer who has to choose colours for a brand, a website or a
product, and defend the choice. It is the companion to
[DESIGN_BIBLE.md](DESIGN_BIBLE.md): that guide says how a site is structured; this one
says how its colour is decided.

Every claim here is tagged with how strong its evidence is (section 2.3). Popular colour
advice mixes measured facts (contrast, colour vision deficiency, perceptual lightness)
with tradition (harmony wheels) and with marketing folklore (precise percentages about
colour and purchase). A professional knows which is which. The research behind this
document, including what could not be read, is listed in section 22.

---

## Contents

0. [How to use this guide](#0-how-to-use-this-guide)
1. [Scope: included and not included](#1-scope-included-and-not-included)
2. [The laws, and how evidence is graded](#2-the-laws-and-how-evidence-is-graded)
3. [How colour actually works (the minimum science)](#3-how-colour-actually-works-the-minimum-science)
4. [What colour does for a brand, and what it does not](#4-what-colour-does-for-a-brand-and-what-it-does-not)
5. [Deriving the brand colour: the eight-step method](#5-deriving-the-brand-colour-the-eight-step-method)
6. [From one colour to a palette: roles](#6-from-one-colour-to-a-palette-roles)
7. [Building shades: scales that behave](#7-building-shades-scales-that-behave)
8. [Neutrals: the colour you use most](#8-neutrals-the-colour-you-use-most)
9. [Contrast: the numbers and how to guarantee them](#9-contrast-the-numbers-and-how-to-guarantee-them)
10. [Combinations: harmony, proportion and pairing](#10-combinations-harmony-proportion-and-pairing)
11. [Semantic and status colour](#11-semantic-and-status-colour)
12. [Interaction states](#12-interaction-states)
13. [Dark theme](#13-dark-theme)
14. [Gradients](#14-gradients)
15. [Colour vision deficiency and data visualisation](#15-colour-vision-deficiency-and-data-visualisation)
16. [Typography and its relationship with colour](#16-typography-and-its-relationship-with-colour)
17. [Culture and markets](#17-culture-and-markets)
18. [Ownership: distinctiveness, consistency and the law](#18-ownership-distinctiveness-consistency-and-the-law)
19. [Specification: screen, print and physical](#19-specification-screen-print-and-physical)
20. [Writing the brand colour principles](#20-writing-the-brand-colour-principles)
21. [Checklists](#21-checklists)
22. [Research record: sources read, sources that failed, open gaps](#22-research-record-sources-read-sources-that-failed-open-gaps)

---

## 0. How to use this guide

### 0.1 Instruction strength

| Word | Meaning |
|---|---|
| **Rule** | Holds for every brand. Contrast floors, never colour alone, tokens only |
| **Default** | The right starting point; change it only with a recorded reason |
| **Avoid** | A known failure, with the reason given |

### 0.2 Order of work

1. New brand: sections 4 and 5 first (strategy, then the colour), then 6 to 15 (the
   system), then 16 (type), 17 and 18 (markets and ownership), 19 (specs), 20 (principles).
2. Existing brand, new product or site: start at section 6 with the brand colour as given,
   and run sections 9, 13 and 15 against it. A brand colour that fails them changes its
   *role*, not necessarily its value (section 6.3).
3. Single decision (a status colour, a gradient, a chart): go to that section, then
   section 9.

### 0.3 The one sentence to remember

**Choose colour for distinctiveness, build it for contrast, assign it by role, and keep
it the same for years.**

---

## 1. Scope: included and not included

### 1.1 Included

| Area | Covered |
|---|---|
| Brand colour derivation | Strategy, category audit, meaning, culture, feasibility, ownership |
| Palette architecture | Roles, tonal scales, neutrals, semantic colours, states, themes |
| Colour science for practitioners | Perceptual lightness, OKLCH and HCT, gamut, contrast models |
| Contrast | WCAG 2.2 in full, APCA as the forward-looking check, step-distance guarantees |
| Combinations | Harmony schemes with their evidence grade, proportion, approved pairs |
| Gradients | Interpolation spaces, the grey dead zone, brand gradient rules |
| Accessibility | Colour vision deficiency, safe palettes, data visualisation palettes |
| Typography | Choosing and pairing brand type, and how weight and size change colour |
| Culture, distinctiveness and trademark | What varies by market, how colour becomes an owned asset |
| Specification | Screen, print (CMYK, spot), physical, and what a colour spec sheet must contain |

### 1.2 Not included

| Area | Why not | Go to |
|---|---|---|
| Logo design | Its own discipline; colour is one input | The project's logo playbook, if it has one |
| Illustration and photography grading | Craft and taste, not rules | A specialist |
| Colour management engineering (ICC profiles, rendering intents) | Technical; only the decisions are here | Print vendor, colour management references |
| Paint, textile and packaging production | Physical processes need vendor proofs | RAL, Pantone and vendor guides |
| Neuromarketing and colour therapy claims | Evidence does not support them (section 4.3) | Not recommended |
| Legal advice | Trademark notes are prompts | A trademark attorney |
| Native platform colour APIs | Implementation detail | Apple and Android documentation |

---

## 2. The laws, and how evidence is graded

### 2.1 The fourteen laws

1. **Distinctiveness beats meaning.** A brand colour earns its value by being unique in
   its category and used consistently, far more than by what the hue "means".
2. **Strategy before swatches.** No colour is chosen before the brand's personality,
   audience, category and markets are written down.
3. **One colour, one job.** Each colour has a role (brand, action, success, error,
   neutral). A colour that does two jobs, such as a red that is both the brand and the
   error, confuses users. When a conflict exists, the semantic role moves.
4. **Work in a perceptual space.** Build scales in OKLCH (or HCT or CIELAB), never by
   HSL arithmetic or `lighten()` and `darken()`. HSL lightness is not perceived lightness.
5. **Lightness is the backbone.** Contrast, hierarchy, legibility and colour-blind safety
   all come from lightness differences. Hue is decoration on top of a value structure.
6. **Contrast is a floor, not a style.** Text 4.5:1, large text 3:1, control edges and
   meaningful graphics 3:1 (WCAG 2.2 AA). Check dark themes with APCA as well.
7. **Never colour alone.** Every meaning carried by colour is also carried by a word, an
   icon, a shape or a 3:1 lightness difference.
8. **Neutrals are most of the interface.** Most of any screen is neutral. Tint the
   neutrals toward the brand hue at very low chroma; never use pure black text on pure
   white for long reading.
9. **The accent is scarce.** The brand colour is the mark and the primary action. Spread
   it everywhere and it signals nothing.
10. **Design dark deliberately.** A dark theme is a second set of tones for the same
    roles, never an inversion.
11. **Test in greyscale and in simulation.** If the design works in greyscale and in a
    colour-vision-deficiency simulator, it works.
12. **Specify for every medium.** A brand colour is a family of values (OKLCH, sRGB hex,
    P3, CMYK coated and uncoated, Pantone, RAL), matched by eye on proofs, not converted
    by formula alone.
13. **Tokens, not values.** Components use role tokens. Raw values live in one source
    file, and nothing computes colours ad hoc.
14. **Consistency is the investment.** Changing a brand colour throws away the memory
    structure built over years. Change it only for a reason worth that cost.

### 2.2 Why law 1 comes first

Ehrenberg-Bass research on distinctive brand assets (Romaniuk) defines a strong asset as
**famous** (most category buyers link it to the brand) and **unique** (they link it to no
other brand), and states that of the two, uniqueness matters most. Practitioners report
that the advantage comes from "whatever the brand's colour was", not from a particular
hue. Pepsi moving from red toward blue to separate itself from Coca-Cola is the textbook
example cited by Labrecque and Milne. A "trust blue" that every competitor already uses
is a weaker choice than a less obvious colour that only you use.

### 2.3 Evidence grades used in this document

| Grade | Meaning | Examples |
|---|---|---|
| **A: measured** | Standards, physics, replicated perception science | WCAG formula, HSL lightness error, colour vision deficiency prevalence, simultaneous contrast, gamut limits |
| **B: supported** | Peer-reviewed studies, consistent but context-dependent | Blue linked to competence and red to excitement in logos; saturation linked to excitement; colour-category congruence |
| **C: practice** | Consistent professional practice in mature design systems, not experiments | 12-step scales, tinted neutrals, one primary action colour, gradient interpolation in OKLCH |
| **D: tradition** | Long-taught theory with weak or no experimental support | Harmony wheel schemes, Itten's proportion numbers, the 60-30-10 rule |
| **E: unreliable** | Widely quoted, no traceable primary source | "62 to 90% of a product judgement is colour", "colour raises brand recognition by 80%" |

---

## 3. How colour actually works (the minimum science)

### 3.1 Three dimensions, and the one that matters most

Every colour has **hue** (which colour: red, blue), **chroma or saturation** (how
colourful versus grey) and **lightness or value** (how light or dark). The Munsell system,
built on measured visual responses, separated these axes and showed that earlier colour
models wrongly treated saturated yellow and saturated blue as the same lightness. (A)

Lightness is the axis the eye uses for edges, reading and shape. Contrast standards,
legibility and colour-blind safety are all lightness. Hue is what people remember about a
brand; lightness is what makes it usable.

### 3.2 Why HSL and RGB fail for building palettes

- HSL gives every hue the same 0 to 100% saturation and the same 50% "lightness", but
  real perceived lightness differs widely by hue. At equal HSL lightness, yellow looks far
  lighter than blue (Stripe; Evil Martians). (A)
- In Bjorn Ottosson's comparison, HSV's lightness prediction error (RMS) is 11.59 against
  Oklab's 0.20. (A)
- Consequence: "add 10% lightness" or Sass `darken()` gives different results per hue,
  and swapping the hue of an accent to make an error colour silently changes its contrast.
- Refactoring UI's warning in practice: computing shades on the fly "is how you end up
  with 35 slightly different blues that all look the same". Define shades up front. (C)

### 3.3 Perceptual spaces to use

| Space | What it is | Use it for |
|---|---|---|
| **OKLCH** (`oklch(L C H)`) | L perceived lightness 0 to 1, C chroma from 0 (grey) up to about 0.37, H hue angle 0 to 360 | Default for building palettes and CSS. Hue anchors: red about 20, yellow 90, green 140, blue 220, purple 320 |
| **Oklab** | Rectangular form of the same space | Gradients and interpolation |
| **HCT** (Material) | Hue and chroma from CAM16, tone from CIELAB L* | Material-style tonal palettes; tone 0 to 100 |
| **CIELAB / LCH** | Older perceptual space | Works, but blue hues drift toward purple when chroma changes (hue 270 to 330), which Oklab fixes |

Example of the drift: `lch(0.35 110 300)` looks blue; lowering chroma to 40 at the same
hue looks "very purple". In OKLCH, `oklch(0.48 0.27 274)` down to chroma 0.1 stays blue.
(A, Evil Martians and Ottosson)

Caveat: OKLCH lightness predicts contrast well but not perfectly. Evil Martians replaced
their own "contrast" claim with "lightness" and now say to verify contrast with APCA.

### 3.4 Gamut: not every colour exists everywhere

- sRGB covers roughly a third of visible colours; Display P3 adds about 30% more.
- Maximum chroma differs by hue and lightness. At OKLCH L 0.44, only blue reaches high
  chroma inside sRGB; a red or green of the same chroma does not exist on an sRGB screen.
- "Really dark yellow isn't actually a thing" (Stripe). Vivid light royal blue is
  impossible. Equal-lightness palettes across hues are "threading a needle".
- Out-of-gamut colours must be mapped. Clipping RGB channels can shift the hue visibly;
  the CSS Color 4 method reduces chroma in OKLCH and keeps the hue.
- Practice: write the sRGB value, then add a P3 override inside
  `@media (color-gamut: p3)`. Example: `oklch(0.7 0.2 145)` in sRGB, `oklch(0.7 0.29 145)`
  for P3. (A and C)

### 3.5 Colour is relative

- **Simultaneous contrast** (Chevreul, 1839): a colour shifts toward the complement of
  its surround. Yellow on blue looks orange-tinted; a grey wall beside a red couch looks
  greenish; grey on black looks lighter than the same grey on white. The effect depends on
  surround size, separation and luminance difference. (A)
- Josef Albers built a whole teaching method on this: colour "is almost never seen as it
  really is". His specific claims were later disputed, but the practical lesson stands:
  **judge a colour in its real context, at its real size, next to its real neighbours,
  never as a swatch on white.** (A for the effect, D for the pedagogy)

---

## 4. What colour does for a brand, and what it does not

### 4.1 What the evidence supports

| Finding | Source | Grade |
|---|---|---|
| Blue logos are linked to the competence dimension of brand personality (reliable, hardworking, secure, intelligent, corporate, successful, leader, confident) | Labrecque and Milne 2012 (as summarised in later replications); replicated for blue vs red logos in a 2022 thesis | B |
| Red is linked to the excitement dimension (energetic, warm, exciting, also aggressive) | Labrecque and Milne 2012; replication | B |
| High saturation in ads raises excitement; high lightness (value) induces relaxation and raised liking for the brand | Gorn et al. 1997 | B |
| A colour congruent with the product type (functional colour for functional products, sensory colour for sensory or social products) gets a more positive response | Bottomley and Doyle 2006 | B |
| Blue stores and logos raise perceived quality and trustworthiness | Listed by Elliot 2015 among findings with five or more independent labs | B |
| Red draws attention (faster visual search) | Elliot 2015 | B |
| Saturation and lightness, not only hue, shape meaning; most research has varied hue only and "chroma has been almost entirely overlooked" | Elliot 2015 | A (as a statement about the literature) |

### 4.2 What context does to all of it

Elliot's review of colour psychology says: "All color effects undoubtedly depend on
certain conditions: culture, gender, age, type of task, variant of color." The field is
"nascent"; early studies often lacked blinding, colour-deficient participant screening and
precise colour specification. Treat every meaning claim as a hypothesis for your
category and market, not a law. (A, as a methodological statement)

### 4.3 What to stop repeating

| Claim | Status |
|---|---|
| "People decide in 90 seconds and 62 to 90% of the judgement is colour" | Singh 2006, a literature review; the figure has no traceable primary source in the visible text. Grade E |
| "Colour increases brand recognition by 38% (or 80%)" | Traced to 1980s and 1990s trade sources (Embry 1984, Johnson 1992). Grade E |
| "Colour ads are read 42% more" | White 1997, a trade book. Grade E |
| "Red makes people hungry", "blue makes people productive" as design rules | Effects exist in some lab conditions, fragile in replication. Grade B at best, not transferable |
| Colour therapy, chakra and "personality colour" systems | No evidential support (Wikipedia, colour theory). Do not use |

### 4.4 What this means for the method

Meaning is a filter, not a generator. Use it to **rule out** colours that fight the brand
personality or the category's functional needs, then choose among the survivors for
**distinctiveness** and **feasibility**.

---

## 5. Deriving the brand colour: the eight-step method

### Step 1. Write the brief

| Input | Example question |
|---|---|
| Personality | Which three adjectives must people feel? Which three never? Map them to Aaker's five dimensions: sincerity, excitement, competence, sophistication, ruggedness |
| Product type | Functional (solves a problem) or sensory-social (gives pleasure, status, identity)? |
| Audience and context | Who, on what device, in what light, in what emotional state? |
| Markets | Every country and culture the brand will reach within five years |
| Media | Screen only, or print, signage, merchandise, packaging, vehicles? |
| Constraints | Existing assets that must stay, regulators, protected symbols |

### Step 2. Audit the category

1. Collect the primary brand colour of the top 10 to 20 competitors and of the
   substitutes people actually use (for a blood-donor app: hospitals, blood banks,
   WhatsApp groups, NGOs).
2. Plot them by hue and by chroma and lightness (OKLCH). Most categories cluster: finance
   in blue, food in red and yellow, health in blue, green and red.
3. Mark the **empty regions**. That is where uniqueness is cheapest.
4. Note the category's *conventions* too: a colour that is too far from the category can
   read as the wrong kind of business (Bottomley and Doyle's congruence finding). The
   target is "recognisably in the category, uniquely ours".

### Step 3. Generate candidates

- Start from the brand's relationship or moment, not from its product's objects.
- Generate 8 to 15 candidate colours across at least three hue families, each with two
  chroma and lightness variants. Remember Elliot: a dusty dark red and a vivid light red
  are different brands.
- Use harmony wheels only as a generator for *secondary* colours later (section 10.1),
  not to choose the primary.

### Step 4. Filter by meaning (B-grade evidence)

For each candidate, ask whether its hue, chroma and lightness support the personality:

| If the brand must feel | Evidence leans toward | Then check |
|---|---|---|
| Competent, reliable, secure | Blue family; moderate chroma | Is the category already saturated with blue? |
| Exciting, energetic, warm | Red, orange; higher chroma | Does red collide with error or danger in the UI? |
| Calm, likeable | Higher lightness (Gorn) | Will it reach 4.5:1 for text or as a button? |
| Sophisticated, premium | Darker, lower chroma, black, deep purple | Does it survive small sizes and dark mode? |
| Rugged, natural | Browns, earthy greens | Does it print well and avoid looking dull on screen? |
| Sincere, friendly | Lighter warm tones | Enough contrast for a primary action? |

Remove candidates that clearly fight the personality. Do not pick the winner here.

### Step 5. Filter by culture (section 17)

Remove or flag candidates with harmful associations in any target market: mourning,
politics, religion, competitors, national flags, protected emblems. Check the colour
*with* its intended partner colours: red with yellow can read as a sale or wedding card in
India; red with white flowers reads as funeral in parts of East Asia.

### Step 6. Filter by feasibility

Each surviving candidate must pass all of these:

| Test | Pass condition |
|---|---|
| Button test | White or near-black text on it reaches 4.5:1; if not, which text colour works? |
| Text test | A darker shade of the same hue reaches 4.5:1 on the light background |
| Dark theme test | A lighter shade reaches 4.5:1 on the dark surface and still reads as the brand |
| Colour vision deficiency | Distinguishable from the status colours (especially success green and error red) in protan and deutan simulation |
| Gamut | Exists in sRGB; note if the intended version needs P3 |
| Print | A CMYK and a Pantone match exist; about 30% of spot colours cannot be simulated in CMYK |
| Small size | Recognisable at favicon size and as a 1px line |
| Semantic collision | Not confusable with the error, warning or success colour you will need |

### Step 7. Test for distinctiveness

- Put the two or three finalists, unbranded, in front of category buyers: "Which brand do
  you associate with this?" Measure fame (share naming your brand) and uniqueness (share
  naming only your brand) once the brand is in market. Practitioners cite thresholds of
  about 70% fame and 60% uniqueness for a strong asset; that benchmark is unverified
  (Grade C), so treat it as a target, not a standard.
- For a new brand, test *confusion*: does the colour make people name a competitor?

### Step 8. Decide, record, protect

- Choose one primary brand colour. Record the brief, the audit, the candidates, the
  reasons each was dropped, and the test results.
- Specify it for every medium (section 19).
- Plan trademark protection early if the colour will be a core asset (section 18).
- Write the colour principles (section 20).

---

## 6. From one colour to a palette: roles

### 6.1 The roles every interface needs

| Role | Job | Typical count |
|---|---|---|
| Brand / primary | The mark and the one primary action per screen | 1 hue |
| Secondary accent (optional) | Lower-emphasis brand moments, selected states, illustration | 0 to 1 hue |
| Neutrals | Backgrounds, surfaces, text, borders, dividers | 1 tinted grey ramp, 8 to 12 steps |
| Success | Done, available, yes | 1 hue |
| Warning | Needs attention soon | 1 hue |
| Error / danger | Failed, destructive | 1 hue |
| Info | Neutral information, links if not brand | 0 to 1 hue (often the brand or a blue) |
| Data visualisation | Categorical, sequential, diverging palettes | Separate set (section 15) |

Refactoring UI's counts: greys "8 to 10 shades"; primary "one, maybe two" colours with
5 to 10 shades each; a complex UI may need up to ten accent hues with 5 to 10 shades each.
(C)

### 6.2 How the major systems split roles

| System | Model |
|---|---|
| **Material 3** | Five key colours (primary, secondary, tertiary, neutral, neutral variant) plus error; each produces a tonal palette; roles such as `primary`, `on-primary`, `primary-container`, `on-primary-container`, `surface`, `surface-container-*`, `outline`, `outline-variant` are assigned tones from those palettes |
| **Carbon (IBM)** | A palette of hues with grades 10 to 100, and role tokens named by element and role (`$text-secondary`, `$layer`, `$border-subtle`, `$support-error`) whose values change per theme |
| **Primer (GitHub)** | Base tokens (never used directly), functional tokens (`fgColor-default`, `bgColor-muted`, `borderColor-danger-emphasis`), and few component tokens. Pattern `{property}Color-{role}-{variant}` |
| **GitLab** | Separate palettes for brand, product UI and data visualisation. In product UI, blue means active, green success, orange attention, red problem, and purple is the brand with no status meaning |
| **Radix** | 12-step scales per hue, each step with a job (section 7.2); a tinted grey chosen to match the accent |

The common rule: **components never use a raw palette value; they use a role.**

### 6.3 Separating brand colour from interface colour

A strong brand colour is often a poor interface colour: too light for text, too close to
red for an error-heavy product, out of gamut, or unreadable in dark mode. Mature systems
handle this by giving the brand colour a narrower interface role:

- GitLab: headlines, body copy and calls to action in brand marketing use white or
  charcoal; brand colours are applied "sparingly", and purple in the product carries no
  status meaning.
- Carbon: "Deliberate hits of color are composed with rich neutrals"; IBM blue is the
  action colour and everything else is used "sparingly and purposefully".
- Material: the brand seed becomes a palette; the brand's exact hex may not appear in the
  UI at all, only its hue and chroma at the tones the roles need.

**Rule:** the brand colour's exact value is required on the logo and brand surfaces. In
the interface it may be adjusted in lightness (never in hue) to meet contrast.

### 6.4 How many brand colours

- One primary. A second only if it has a job the primary cannot do.
- Extra brand colours (illustration, campaign, gradient-only) live in a separate,
  clearly labelled set. GitLab reserves pink "exclusively for gradients".
- Every added hue is another colour that can collide with a semantic role.

---

## 7. Building shades: scales that behave

### 7.1 What a scale must do

- Step evenly in **perceived** lightness.
- Keep the hue recognisably the same from lightest to darkest.
- Peak in chroma near the middle, fall toward both ends (very light and very dark colours
  cannot hold high chroma).
- Map each step to a known job and a known contrast against the backgrounds.

### 7.2 The step jobs (Radix 12-step model, C)

| Step | Job |
|---|---|
| 1 | App background |
| 2 | Subtle background (cards, sidebars, striped rows) |
| 3 | UI element background, normal |
| 4 | UI element background, hover |
| 5 | UI element background, active or selected |
| 6 | Subtle borders and separators on non-interactive things |
| 7 | Borders of interactive elements, focus rings |
| 8 | Stronger borders, hover borders |
| 9 | Solid backgrounds: the purest, highest-chroma step (buttons, badges, brand fills) |
| 10 | Hover on solid backgrounds |
| 11 | Low-contrast text (guaranteed APCA Lc 60 on step 2) |
| 12 | High-contrast text (guaranteed APCA Lc 90 on step 2) |

Most step-9 colours take white text; light hues (sky, mint, lime, yellow, amber) are
designed for dark text on steps 9 and 10. Expect the same of any brand colour: **decide
the text colour on the brand fill as part of the brand decision.**

Alternative numbering: Tailwind uses 50, 100 to 900, 950 (11 steps); Refactoring UI
uses 100 to 900 (9 steps, base at 500, pick 700 and 300 first, then fill); Carbon uses
10 to 100; Spectrum uses 100 to 1600 (16 steps). The numbering does not matter. **The job
of each step and its contrast do.**

### 7.3 A recipe in OKLCH (C, derived from Tailwind v4 and Radix values)

1. Pick the brand colour. Convert to OKLCH. Note L, C, H.
2. Fix target lightness steps. A working set for 12 steps, light to dark:

| Step | L (OKLCH) | Chroma as share of the hue's peak |
|---|---|---|
| 1 | 0.985 | 5% |
| 2 | 0.97 | 10% |
| 3 | 0.935 | 20% |
| 4 | 0.89 | 30% |
| 5 | 0.83 | 45% |
| 6 | 0.76 | 60% |
| 7 | 0.68 | 80% |
| 8 | 0.61 | 95% |
| 9 | brand L (often 0.50 to 0.65) | 100% |
| 10 | brand L minus 0.05 | 95% |
| 11 | 0.42 to 0.48 | 75% |
| 12 | 0.25 to 0.30 | 45% |

3. Keep hue within a few degrees. Tailwind's blue drifts from 254.6 at 50 to 267.9 at
   950, and that drift is deliberate: darker blues lean toward indigo, lighter blues toward
   sky. Small, consistent hue rotation across a scale makes it feel natural. Lyft's
   ColorBox generator exposes this directly with hue start, hue end and a hue curve
   (for example a pink scale from hue 315 to 293).
4. Map to gamut (reduce chroma, keep L and H) for sRGB; add P3 values if wanted.
5. Measure contrast of every text and fill step against steps 1 and 2 and against white
   and the dark surface. Adjust L, not hue, until the guarantees in section 9.4 hold.
6. Look at it. "Trust your eyes, not the numbers" (Refactoring UI). Then lock it.

Tailwind v4 values for orientation: blue-500 is `oklch(62.3% 0.214 259.8)`, blue-600
`oklch(54.6% 0.245 262.9)`, blue-900 `oklch(37.9% 0.146 265.5)`; chroma peaks at 600 and
falls at both ends.

### 7.4 Contrast-first generation

The alternative is to start from contrast targets, not lightness. Adobe's Leonardo takes
key colours and a list of target contrast ratios against a background ("blue at 3:1 and
4.5:1 on white") and interpolates a scale that hits them. It also lets the end user
change overall contrast, brightness and saturation, and regenerates every colour. Use this
when accessibility guarantees matter more than even steps, or when you need adjustable
themes. (C)

### 7.5 Avoid

- Shades made with `lighten()`, `darken()` or opacity on a brand colour.
- Building colours by string arithmetic on tokens (appending hex alpha to a CSS variable
  is invalid CSS).
- A scale whose "500" is the brand colour if the brand colour is not mid-lightness:
  put the brand where its lightness falls.
- Ad hoc new shades. "Avoid adding new shades too often."

---

## 8. Neutrals: the colour you use most

### 8.1 Why neutrals decide the look

"Text, backgrounds, panels, form controls: almost everything in an interface is grey"
(Refactoring UI). The neutral ramp sets the temperature, the quality and the readability
of the whole product.

### 8.2 Tint them

- Pure grey (chroma 0) is fine and safe. A tinted grey looks more designed.
- Tint toward the brand hue at very low chroma. Values seen in practice: Tailwind gray
  uses OKLCH chroma 0.002 to 0.034 at a blue hue; Material's tonal spot neutrals use HCT
  chroma about 5 to 6, neutral variant about 8.
- Radix pairs greys by accent hue: mauve with reds, pinks and purples; slate with blues;
  sage with teals and greens; olive with grass and lime; sand with yellow, amber, orange
  and brown.
- Warning (Radix): saturated greys in dark mode compete with colourful badges.

### 8.3 The ends

- Darkest text: a very dark tinted grey, not pure black. "True black tends to look
  pretty unnatural" (Refactoring UI). Butterick advises dark grey text on screens because
  screens emit light and pure black on white is harsh.
- Lightest background: an off-white or white. A subtle off-white makes white cards lift.
- **The page and the card must differ.** A card the same colour as the page (1:1) makes
  grouping invisible; lift it with a lighter surface or a quiet shadow.

### 8.4 Neutral jobs (Primer example)

Primer's neutral scale 0 to 13: steps 0 to 5 for backgrounds, 7 and 8 for borders (step 8
is "the minimum contrast value for interactive control borders"), 9 and 10 for text
(step 9 on 0 to 4, step 10 on 5 and 6). Use the same pattern: backgrounds, borders,
text, each step with a stated contrast.

---

## 9. Contrast: the numbers and how to guarantee them

### 9.1 WCAG 2.2 (the legal and practical standard today), A

| Item | Minimum | Notes |
|---|---|---|
| Body text (SC 1.4.3, AA) | **4.5:1** | Includes placeholder text and text shown on hover or focus |
| Large text | **3:1** | 18pt (24px) regular or 14pt (about 18.66px) bold |
| Enhanced (AAA, SC 1.4.6) | 7:1, or 4.5:1 for large text | |
| Control boundaries, states, focus indicators, meaningful graphics (SC 1.4.11) | **3:1** against adjacent colours | |
| Thresholds are not rounded | 4.499:1 fails 4.5:1 | |

**Why these numbers:** 3:1 is the ISO 9241-3 and ANSI/HFES 100 minimum for normal vision.
20/40 vision (typical at about age 80) corresponds to a contrast sensitivity loss of about
1.5, so 3 × 1.5 = 4.5:1. AAA's 7:1 is tied to 20/80 vision.

**Formula:** relative luminance L = 0.2126 R + 0.7152 G + 0.0722 B on linearised channels
(C / 12.92 if C ≤ 0.04045, else ((C + 0.055) / 1.055) ^ 2.4). Ratio = (L1 + 0.05) /
(L2 + 0.05), lighter over darker, range 1:1 to 21:1.

**Exemptions:** logos and logotypes; incidental text (inactive controls, pure decoration);
disabled controls; native controls the author has not restyled; essential presentations
(photographs, flags, heat maps). Brand guidelines do **not** exempt ordinary text.

**Non-text contrast details:** a control with visible text or an icon does not need a
visible boundary; one identified only by its shape does. Author hover effects need not
reach 3:1, but must not reduce the component's own contrast. Passing examples from the
W3C: input border `#767676` on white; focus indicator `#949494` on white (3:1).

**Use of colour (SC 1.4.1, Level A):** colour alone may not carry information. But a
**lightness difference of 3:1 or more counts as a non-colour cue.** So a link that is 3:1
darker than its surrounding text is distinguishable without an underline; a red and green
pair at similar lightness is not.

### 9.2 APCA (the forward-looking check), B

The Accessible Perceptual Contrast Algorithm is a candidate for future WCAG 3 work, not a
standard yet. Its authors argue that WCAG 2 "far overstates contrast for dark colors",
so a pair that passes 4.5:1 near black can be unreadable, which matters most for dark
themes.

APCA reports lightness contrast **Lc**, signed by polarity (dark on light positive, light
on dark negative), roughly 0 to 106. Doubling Lc roughly doubles perceived contrast.

| Lc | Use |
|---|---|
| 90 | Preferred for body text, 14px and up at weight 400 |
| 75 | Minimum for body text columns, 18px and up at 400 |
| 60 | Minimum for other content text: 24px at 400 or 16px at 700 |
| 45 | Headlines (36px at 400 or 24px bold); detailed pictograms |
| 30 | Absolute minimum for any text (placeholder, disabled); large solid non-text |
| 15 | Minimum for any discernible non-text, at least 5px in its smallest dimension; below this, treat as invisible |

For large text in dark mode, keep contrast **below** Lc 90 (very high contrast with large
light text causes glare).

**Practice:** pass WCAG 2.2 (required), and check dark themes and very light or very dark
pairs with APCA (recommended).

### 9.3 Weight and size change contrast

- Thin and unusual fonts render fainter than their CSS colour; W3C encourages a heavier
  weight or a margin above the minimum.
- APCA ties its levels to size and weight explicitly.
- Butterick: a thin or small font can carry a more intense colour than a heavy or large
  one. Coloured type on a coloured background is rarely a good idea.

### 9.4 Guarantee contrast by step distance

Make contrast a property of the scale, so a designer never computes it:

| System | Guarantee |
|---|---|
| **Stripe** | "Any two colors are guaranteed to have sufficient contrast for small text if they are at least five levels apart, and at least four levels apart for icons and large text." Achieved by giving every hue the same lightness curve in CIELAB |
| **Carbon** | A table of minimum grade steps per grade. For example Gray 10 needs Gray 60 or darker for 4.5:1 (5 steps) and Gray 50 or darker for 3:1 (4 steps) |
| **Radix** | Step 11 reaches Lc 60 and step 12 Lc 90 on step 2 of the same scale |
| **Primer** | Named neutral steps are the minimum for borders and text on named background steps |

**Default:** publish a "magic number" table for your palette: how many steps apart two
colours must be for text, large text and control edges, in light and dark. Then lint for
it.

### 9.5 Contrast is not hierarchy

Passing contrast makes something *readable*. It does not make it *important*. Hierarchy
comes from size, weight, position and the scarcity of the accent. A screen where
everything passes 7:1 and nothing stands out has failed.

---

## 10. Combinations: harmony, proportion and pairing

### 10.1 Harmony schemes: use as generators, not as rules (D)

| Scheme | Definition | Character |
|---|---|---|
| Monochromatic | Tints, tones and shades of one hue | Calm, unified; needs lightness contrast to work |
| Analogous | Neighbouring hues (base plus about 30° either side) | Cohesive, usually one temperature |
| Complementary | Opposite hues | Maximum hue contrast; hard to balance at full chroma |
| Split-complementary | Base plus the two hues beside its complement (about 150° and 210°) | Contrast with less tension |
| Triadic | Three hues about 120° apart | Lively; one must dominate |
| Tetradic | Two complementary pairs | Hardest to balance |

**What the evidence says:** most claimed effects of these schemes carry "citation needed"
tags; colour harmony depends on individual, cultural, contextual and perceptual factors,
and formulas "may provide some guidance but have limited practical application". The
traditional red-yellow-blue wheel is inaccurate as a model of colour mixing, and
"opposite" depends on which wheel you use (RYB, RGB or a perceptual wheel give different
complements).

**How a professional uses them:** to *propose* secondary and accent hues, which are then
fixed in a perceptual space so the combination has a deliberate **lightness** structure.
Two colours that harmonise in hue but match in lightness will vibrate at the edge and
fail colour-blind users.

### 10.2 Value structure first

Munsell's lesson and Albers' lesson together: a combination works when its lightness
relationships are clear. Before judging hues, convert the palette to greyscale. If the
greyscale version has a clear light, middle and dark, and the important things are
furthest apart in lightness, the combination is sound. (A for the perception, C for the
practice)

### 10.3 Proportion

| Principle | Evidence |
|---|---|
| One dominant colour (the ground), a subdominant, and a small accent | D: Itten's "contrast of extension" (areas sized to each colour's visual weight); the exact Goethe proportions often quoted could not be verified in readable sources |
| 60-30-10 (dominant, secondary, accent) | D: a folk rule with no traceable origin found; useful as a reminder that the accent should be small |
| Neutrals dominate interfaces | C: Carbon, GitLab, Refactoring UI all say so |
| Light, high-value colours need more area to balance dark, saturated ones | D, consistent with the visual-weight idea |
| Less colour is needed in dark UI, because colour stands out more on dark | C: GitLab |

**Default for an interface screen:** about 70% neutral ground, 15 to 20% ink and neutral
structure, 5 to 10% brand accent, under 5% semantic colour. Measure by area on real
screens, not by intent.

### 10.4 Approved pairs: the pairing matrix

Do not let designers pick foreground and background freely. Publish a matrix:

| Foreground ↓ / Background → | Page | Surface | Brand fill | Dark surface |
|---|---|---|---|---|
| Primary text | 16:1 ✓ | 15:1 ✓ | not allowed | n/a |
| Secondary text | 7:1 ✓ | 6.5:1 ✓ | not allowed | n/a |
| Text on brand | n/a | n/a | 6.6:1 ✓ | n/a |
| Brand as text | 5.2:1 ✓ | 5.0:1 ✓ | n/a | use brand-light |

(Fill in the real numbers for your palette; the figures above are illustrative.) Every
cell is either a measured ratio with a pass mark or "not allowed". Material's version of
this rule: always pair `on-X` on `X` and `on-X-container` on `X-container`; mixing roles
(content colour from one family on a container from another) is called out as a contrast
failure.

### 10.5 Combinations to avoid

- Red and green as the only difference between two states (section 15).
- Two saturated colours of similar lightness side by side (edge vibration, colour-blind
  failure).
- Coloured text on a coloured background of a different hue.
- Brand colour as a large background behind long text.
- A combination that reads as another brand, a flag, a party, a festival or a sale in a
  target market (section 17).

---

## 11. Semantic and status colour

### 11.1 Conventions

| Meaning | Usual hue | Variations seen |
|---|---|---|
| Error, danger | Red | Carbon red 60; Material error hue about 25 |
| Serious warning | Orange | Carbon orange 40 |
| Warning, attention | Yellow or amber | Carbon yellow 30; Primer "attention"; GitLab orange |
| Success | Green | Carbon green 60; Primer uses success green for primary buttons |
| Information, active | Blue | GitLab blue "indicates a current or active state" |

### 11.2 Rules

- **Each status colour means one thing** across the whole product.
- **Never colour alone:** an icon and a word with every status (W3C 1.4.1; Spectrum: "For
  every usage of color as a feedback method, there should be an accompanying label and/or
  icon").
- **If the brand colour is a semantic hue, the semantic role moves.** A red brand cannot
  also be the error colour: move errors to a distinct brick or amber-brown with an icon and
  ink text, and keep urgency in shape, weight and words. A green brand needs a success
  colour that differs clearly in lightness or a success style that does not rely on hue.
- **Status on a fill:** use the family's soft background, its border, and its dark ink
  for text (soft / base / ink triplet), so text contrast is guaranteed.
- **Success and failure shown together:** GitLab discourages green with red and uses
  green 500 with magenta 600 instead.
- **Keep the set small.** More than five or six status indicators overwhelm users
  (Carbon).
- Check meanings per market: red means "up" on financial charts in mainland China, Japan,
  South Korea and Taiwan (section 17).

---

## 12. Interaction states

| State | Carbon | GitLab | Radix |
|---|---|---|---|
| Hover | Half a step: lighter for dark values (Black to 70), darker for light values (60 to White) | One step darker | Background step 3 to 4; solid 9 to 10 |
| Active / pressed | Two full steps | Two steps darker | Step 5 |
| Selected | One full step | n/a | Step 5 |
| Focus | 2px, Blue 60 on light, White on dark; must reach 3:1 | Same as hover plus a ring | Step 7 or 8 ring |
| Disabled | Grey family only; exempt from contrast; no hover or focus | n/a | n/a |

**Rules:** define states as step offsets in the scale, never as opacity on top of colour
(opacity reads as a slow repaint and breaks contrast unpredictably); a state change must
not rely on colour alone (GitLab: combine with other visual feedback); focus always
reaches 3:1.

---

## 13. Dark theme

### 13.1 Principles

- Dark is a **second set of tones for the same roles**, never an inversion. Name tokens by
  role (`--accent`, not `--highlight-yellow`), because "yellow may not be yellow in dark
  mode" (web.dev).
- Use dark grey, not black, for surfaces. Material: dark grey "increases visibility for
  shadows and also reduces eye strain for light text".
- **Elevation goes lighter.** In dark themes, each raised layer is one step lighter
  (Carbon: Gray 100 background, then Gray 90, 80, 70). Never place a component darker than
  its background except in high-contrast mode.
- **Brand and accent colours get lighter and usually less saturated** in dark themes, so
  they reach contrast on dark surfaces without glowing.
- Images: slightly less vibrant in dark mode is preferred by most users (web.dev cites
  user research); SVG icons can use `currentColor`.
- Check dark pairs with APCA; WCAG 2 overstates dark contrast.
- Less colour is needed: colour stands out more on dark (GitLab).

### 13.2 The Material baseline as a worked reference (A, from source code)

| Role | Light tone | Dark tone |
|---|---|---|
| Primary | 40 | 80 |
| On primary | 100 (white) | 20 |
| Primary container | 90 | 30 |
| On primary container | 10 | 90 |
| Error | 40 | 80 |
| Outline | neutral-variant 50 | neutral-variant 60 |
| Outline variant | neutral-variant 80 | neutral-variant 30 |
| Surface | neutral 98 | neutral 6 |
| Surface container lowest | 100 | 4 |
| Surface container low | 96 | 10 |
| Surface container | 94 | 12 |
| Surface container high | 92 | 17 |
| Surface container highest | 90 | 22 |
| On surface | neutral 10 | neutral 90 |
| Inverse surface | neutral 20 | neutral 90 |

The pattern to copy: in light, colourful roles sit near tone 40 with text at 100 or 10;
in dark, they flip to about 80 with text at 20 or 90; surfaces in dark sit at tones 4 to
22, each container level a little lighter.

### 13.3 Implementation

- Respect `prefers-color-scheme`, and let the user override it (web.dev).
- Set `color-scheme: light dark` so form controls and scrollbars follow.
- Apply the choice before first paint (inline script or server hint) to avoid a flash.
- Set `theme-color` per scheme.
- Places outside the DOM (email, manifest, canvas libraries) take literal values from the
  light set, not CSS variables.

---

## 14. Gradients

### 14.1 The grey dead zone

CSS gradients by default interpolate each RGB channel separately. Yellow (255, 255, 0) to
blue (0, 0, 255) passes a midpoint near (127.5, 127.5, 127.5): grey. Any two hues far
apart on the wheel, especially complements, go muddy in the middle. (A, Josh Comeau)

### 14.2 Interpolation spaces

Modern CSS lets you choose: `linear-gradient(in oklch, yellow, blue)`.

| Space | Behaviour | Use |
|---|---|---|
| srgb (old default) | Dead zone in the middle; not perceptually linear | Avoid for hue-to-hue brand gradients |
| srgb-linear | Not perceptually linear; black and white packed at the ends | Light maths, not UI |
| hsl | No dead zone, but too bright and vivid; ignores perception | Avoid for brand work |
| lab / lch | Perceptually consistent; lch vivid but can shift hue (needs a midpoint) | Usable |
| **oklab** | No grey middle, no blue-to-purple shift; default for animation and interpolation | Smooth fades, single-hue and two close hues |
| **oklch** | Vivid, perceptually linear lightness, "no surprises" with blue and purple; easy to go out of gamut | Hue-led brand gradients |

Hue direction for polar spaces: `shorter hue` (default), `longer hue`, `increasing`,
`decreasing`. Gradients are calculated in premultiplied alpha, which prevents grey
fringes when fading to transparent.

### 14.3 Rules for brand gradients

1. Prefer adjacent hues (analogous). The midpoint is a colour that already belongs.
2. For distant hues, interpolate in OKLCH or add an explicit midpoint stop.
3. For browsers without colour-space interpolation, precompute several intermediate
   stops in OKLCH (Comeau's technique); between similar colours, RGB interpolation is
   harmless.
4. At most three colours plus the base (GitLab). Always include a core brand colour.
5. Keep lightness and chroma of the endpoints roughly matched unless the gradient is
   meant to read as light-to-dark.
6. Never use a gradient in place of a sequential data palette (Carbon).
7. Text over a gradient: check contrast at the lightest and darkest point under the
   text, not at the endpoints. (Synthesis, C)
8. Large, dark, low-contrast gradients band. Keep segments short in colour distance, and
   consider a faint noise layer. (Synthesis, C)
9. Keep chroma moderate to stay in gamut; check the sRGB fallback.

---

## 15. Colour vision deficiency and data visualisation

### 15.1 Prevalence (A)

| Group | Rate |
|---|---|
| Men of Northern European descent, red-green deficiency | About 8% (1 in 12) |
| Women of Northern European descent | About 0.5% (1 in 200) |
| Asian men | About 4 to 5% |
| African men | About 4% (Okabe and Ito) |
| Protan (red) | About 2% of men |
| Deutan (green) | About 6% of men; deuteranomaly is the most common form |
| Tritan (blue-yellow) | Under 0.01%, equal in men and women |
| Dichromacy (severe) | About 2 to 3% of men; anomalous trichromacy (weakness) about 6 to 7% |

In practice: about 1 in 25 of any mixed audience. Ten thousand users means about 400
colour-blind users.

### 15.2 Pairs that fail

Red and green; green and brown; red and brown; blue and violet; yellow and yellow-green;
orange and light green; sky blue and pink; grey, pale blue and pale green; pink,
turquoise and grey (all can look grey to green-blind readers). Protanopes see dark red as
nearly black, so red text and black text look alike. Red on a dark background, and red
on green, are unreadable. (A, Okabe and Ito; Datawrapper)

### 15.3 Rules

1. **Get it right in black and white.** If it reads in greyscale, colour-blind users can
   read it.
2. Vary lightness, not only hue, between colours that must be told apart.
3. **Blue is the safest hue; blue with orange (or red) is the safest pair.**
4. Use vermilion instead of pure red; bluish green instead of yellow-green; reddish
   purple instead of violet (Okabe and Ito).
5. Add a second channel: icons, labels, patterns, line styles, position.
6. Label directly instead of using a colour legend.
7. Simulate (Chrome DevTools vision deficiency emulation, Color Oracle, Sim Daltonism,
   Coblis, Viz Palette), and remember simulators are approximations; test with
   colour-blind people when it matters.

### 15.4 The Okabe-Ito palette (A, verified in Wilke's table)

| Name | Hex |
|---|---|
| Orange | #E69F00 |
| Sky blue | #56B4E9 |
| Bluish green | #009E73 |
| Yellow | #F0E442 |
| Blue | #0072B2 |
| Vermilion | #D55E00 |
| Reddish purple | #CC79A7 |
| Black | #000000 |

Use it as the default categorical palette when the brand has no tested data palette.
Even here, some pairs are hard in thin lines: use thicker marks and labels.

### 15.5 Data palettes

| Type | For | Rules |
|---|---|---|
| Categorical | Unordered groups | Different hues with **different lightness**; best with 3 to 5 categories; past about 8, label directly instead (Wilke). Apply in a fixed order (Carbon's 14-colour order; GitLab's blue, orange, aqua, green, magenta, with blue always first) |
| Sequential | Low to high | One hue (or two for more steps) varying monotonically in lightness; in light themes darkest means largest, in dark themes lightest means largest (Carbon) |
| Diverging | Two directions from a midpoint | Light middle, darker toward both ends in two hues; red-cyan for hot and cold, purple-teal where temperature does not apply (Carbon) |
| Highlight | One thing matters | Grey everything else; baseline colours must not compete (Wilke) |

**Avoid** rainbow scales: they are non-monotonic in lightness, yellow, light green and
cyan take about a third of the range, and they "obscure data features" (Wilke). Avoid
large areas of fully saturated colour.

---

## 16. Typography and its relationship with colour

### 16.1 Choosing a brand typeface

Criteria (C, practice; the Google Fonts guidance pages could not be read, see section
22):

| Criterion | Why |
|---|---|
| Voice | Serif reads editorial or heritage; geometric sans reads modern or technical; humanist sans reads friendly and clear; rounded reads soft |
| Legibility | Generous x-height, open apertures, distinct I, l and 1 and O and 0, especially at 14 to 16px |
| Script coverage | Every script the brand will need within a few years (for India: Devanagari and at least the major regional scripts) |
| Family depth | At least regular, semibold or bold, and italic; a variable font if available |
| Licence | Web, app, print, and logo use; licences are usually per user (Butterick) and sharing one across an organisation is the commonest violation |
| Performance | Each weight and script is a file a slow phone downloads |
| Distinctiveness | System defaults are overexposed; Butterick ranks Arial, Verdana, Tahoma and Trebuchet as "fatal to your credibility" for professional work |

### 16.2 Pairing

| Rule | Source |
|---|---|
| Mixing fonts is optional. One family with weight and size variation goes far | Butterick |
| "Most documents can tolerate a second font. Few can tolerate a third. Almost none can tolerate four" | Butterick |
| Two fonts must be identifiably different; lower contrast can work better than high (two serifs, as in newspapers) | Butterick |
| The reliable shortcut: fonts by the same designer, or a superfamily | Butterick |
| Sans headings with serif body is the most popular pairing | Smashing (Bonneville) |
| Avoid two faces of the same classification from different families (slab with slab) | Smashing |
| Match mood and proportions (x-height, width) so neither dominates; pair a strong personality with a neutral partner | Smashing |
| Give each font a fixed role and keep it; one font per paragraph | Smashing, Butterick |

### 16.3 Readability numbers (Butterick, for orientation)

Web body 15 to 25px; line spacing 120 to 145% of size; line length 45 to 90 characters
(2 to 3 lowercase alphabets). Most product systems settle on 16 to 17px body, 1.5 line
height, 65 characters.

### 16.4 How type and colour interact

- **Weight and size change perceived contrast.** Thin, small text needs more contrast;
  APCA lowers the required Lc as size and weight rise (section 9.2).
- **A thin or small font can carry a more intense colour than a heavy or large one**
  (Butterick). Large areas of saturated colour (big bold headings in the brand colour)
  feel louder than the same colour in small text.
- **Coloured body text is not emphasis.** At body size, colour is a weak signal and costs
  contrast. Use weight for emphasis; reserve colour for links and actions.
- **Coloured type on coloured backgrounds** should be avoided unless measured and
  approved in the pairing matrix.
- **Brand colour as text** needs its own darker shade that passes 4.5:1; the brand fill
  value usually does not.
- **Dark mode type:** large light text on very dark grounds can glare; keep it below
  APCA Lc 90.
- Body text on screen: very dark grey on off-white reads better than pure black on pure
  white (Butterick; Refactoring UI).

---

## 17. Culture and markets

### 17.1 What varies (grade C: practitioner sources; the key academic review could not be read in full)

| Colour | Common associations | Flips and cautions |
|---|---|---|
| Red | Passion, energy, danger, warning (West, Middle East) | Luck, joy and weddings in China; ambition and desire in India; red means "up" on Chinese, Japanese, Korean and Taiwanese financial charts; death in ancient Egypt |
| Blue | Trust, authority, calm (UK, US, Western Europe; also US, Japan, Korea in some sources) | Mourning in parts of Latin America and Iran; femininity coding varies by country |
| Green | Nature, health, new life, luck | Green hat signals infidelity in China; death in parts of Latin America; danger in Malaysia; envy in the US; the colour of Islam and of Ireland |
| Yellow | Sunshine, joy | Commerce and trade, and knowledge, in India; courage in Japan; envy in Germany; mourning in Egypt and parts of Latin America; caution everywhere on roads |
| White | Purity, weddings (West) | Death and mourning in parts of East Asia; red and white floral pairings read as funeral |
| Black | Mourning, mystery, luxury | Rebirth as well as mourning in parts of the Middle East |
| Purple | Royalty, luxury | Mourning in Brazil and parts of Latin America; quality and trust in China, Korea, Japan |
| Orange | Mostly positive; energy, warmth | Buddhist and Hindu robes (enlightenment); national colour of the Netherlands |
| Pink | Softness, femininity (US) | Trust in South Korea (one source); gender coding has changed over time |

### 17.2 Near-universal versus local

Shared across many cultures: black with sadness and death, red with danger on signs,
green with nature, blue with calm. Everything else flips somewhere. The naming of colours
follows broad universal patterns (Berlin and Kay); their meanings do not.

### 17.3 Rules for multi-market brands

1. Test the finalist colours, with their partner colours, with local people in each
   market. No table is enough.
2. Check mourning, funeral and memorial contexts, especially for health, charity and
   donation brands.
3. Check political parties, religious symbols, national flags and dominant competitors in
   each market. Turmeric yellow with red, for example, reads as a festival sale in India,
   drifts toward politically coded saffron on cheap screens, and yellow means caution on
   triage tags.
4. Check status and financial colour meanings (red up or down).
5. Give translators physical colour samples, not colour names.
6. Avoid protected emblems: the red cross and red crescent are protected by law in most
   countries; government and health authority seals are off limits.

---

## 18. Ownership: distinctiveness, consistency and the law

### 18.1 Building colour into an asset

- An asset must be famous and unique. The Distinctive Asset Grid (Romaniuk) sorts
  elements into **use or lose** (famous and unique: can replace the name), **invest**
  (unique, not yet famous: needs exposure, not change), **avoid** (famous but shared:
  "will trigger competitors to copy") and **test or ignore** (neither).
- Consistency builds it. Inconsistency in "colours, fonts, logos and the like" is "the
  enemy" of asset building; make assets non-negotiable in every brief.
- Pair the colour with the brand name until the colour alone triggers recall.
- Industry data (Ipsos and JKR, over 26,000 consumers, via ANA): only about 15% of brand
  assets are "truly distinctive". Most brands do not own their colour. (B, secondary)
- Practitioners note that a colour can be distinctive in one category and "just another
  colour" in another. Uniqueness is always within a category.

### 18.2 The cost of change

Tropicana replaced its orange-with-straw pack with a plain design and reverted in under a
month; Romaniuk cites an estimated $26.3m sales cost. Whatever the exact figure, the
lesson is consistent across sources: **refresh execution, keep the assets.** Change the
core colour only when it truly fails (contrast, culture, collision, legal), and then plan
a bridge.

### 18.3 Colour as a trademark (A for the cases; not legal advice)

- **United States:** *Qualitex v. Jacobson* (1995, unanimous) held that colour alone can
  be a trademark once it has acquired secondary meaning. Owens Corning won pink for
  insulation in 1985. The **functionality doctrine** bars colours that serve a purpose:
  purple for coated abrasives (colour coding), pink for wound dressings (skin match),
  orange and yellow for public telephones (visibility), black for outboard motors
  (aesthetic functionality: matches boats, looks smaller), John Deere green for loaders
  (farmers match loaders to tractors).
- **European Union:** a colour mark must be represented in a way that is "clear, precise,
  self-contained, easily accessible, intelligible, durable and objective" (Sieckmann). Use
  Pantone or RAL codes. Registration usually needs proof of acquired distinctiveness.
- **United Kingdom:** Cadbury's purple (Pantone 2685C) was first allowed for milk
  chocolate, then reversed on appeal in 2014 partly because the description
  ("predominant colour") was not precise enough. A colour described as one colour can be
  registered; "predominantly a colour" cannot.
- **China:** a single colour cannot be registered; combinations can.
- **India:** single-colour claims are hard because distinctiveness is hard to prove;
  combinations are more realistic.
- Examples of protected colours: Telekom magenta, Milka lilac, Tiffany blue (Pantone
  1837), UPS brown, John Deere green and yellow, DeWalt yellow and black.

**Practical rules:** a colour combination is easier to own than a single colour; define
it precisely (Pantone, RAL, Lab values) from day one; keep dated evidence of consistent
use; avoid any colour that is functional for the product type.

---

## 19. Specification: screen, print and physical

### 19.1 What a brand colour specification contains

| Field | Example | Why |
|---|---|---|
| Name and role | "Crimson, brand and primary action" | Roles are the contract |
| OKLCH | `oklch(0.47 0.18 18)` | Source of truth for scales |
| sRGB hex | #B0102B | Web and app |
| P3 (optional) | `color(display-p3 ...)` | Wide-gamut screens |
| RGB | 176, 16, 43 | Office and video tools |
| CMYK coated and uncoated | Separate values, proofed | Paper changes colour |
| Pantone C and U | Matched on a physical guide | Spot printing |
| RAL or NCS (if physical) | For paint, signage, vehicles | |
| Text colour on it | White, 6.6:1 | Part of the colour |
| Darker text shade | For brand-coloured text | |
| Dark theme variant | Lighter tone for dark surfaces | |
| Approved pairs | From the pairing matrix | |
| Not allowed | "Never as error, never behind long text" | |

### 19.2 Print realities (A)

- Most print is CMYK process; a spot (Pantone) ink is mixed to one colour. About 30% of
  Pantone spot colours cannot be simulated in CMYK; extended-gamut seven-ink printing
  covers about 90% versus about 60% for CMYK.
- Coated, matte and uncoated papers change the same ink's appearance. Pantone guides
  yellow with age and should be replaced.
- Screen colours outside the CMYK gamut must be approximated; the reverse also happens
  (some CMYK colours are outside sRGB).
- Vivid screen brand colours (electric blues, neon greens, hot magentas) often print
  dull. Check printability before choosing, not after.
- Spotify's guide: "Don't use over-saturated colors for CMYK printing."
- Pantone values for screens are approximations, and many Pantone colours fall outside
  sRGB. Match by proof, not by converter.

### 19.3 Brand guide conventions

Brand guides typically list primary, secondary and neutral colours with values for each
medium, logo colourways (full colour only on approved backgrounds; one-colour versions
elsewhere), and do and do-not examples ("Don't introduce new colors outside our brand
palette"; "Do choose colors with high contrast to ensure accessibility", Spotify). Many
published guides state no proportion rule at all; write one anyway (section 20).

---

## 20. Writing the brand colour principles

A brand's colour principles are short statements that let anyone make the right colour
decision without asking. Write them in this structure.

### 20.1 The principles template

| Section | Content | Example |
|---|---|---|
| Why our colour | One paragraph: the personality, the category position, the meaning filter, the uniqueness | "Crimson is the category's colour, made ours by the shade, the paper ground and the rule that red is never an alarm" |
| Roles | One line per colour: what it is for and what it is never for | "Green means yes, always with a tick or a word" |
| Proportion | A measurable rule per screen and per brand surface | "Paper 70, ink 15, crimson 10, green 5 at most" |
| Never | A short list of banned uses | "Red is never urgency and never an error by itself" |
| Pairing matrix | The approved foreground and background pairs with ratios | Section 10.4 |
| Scales | The tonal scales, step jobs and the step-distance contrast table | Sections 7 and 9.4 |
| Themes | How each role maps in light and dark | Section 13 |
| Status | The semantic colours and their icons and words | Section 11 |
| Data | The categorical, sequential and diverging palettes and their order | Section 15 |
| Type | The typefaces, weights and how colour applies to text | Section 16 |
| Specs | The values for every medium | Section 19 |
| Markets | Associations checked and avoided per market | Section 17 |
| Change control | Who may add a colour, and how (token file, contrast check, documentation, decision record) | |

### 20.2 Principles worth adopting by default

1. The brand colour is the mark and the primary action. Nothing else.
2. Chrome (headers, footers, navigation) is neutral; the accent signals action.
3. Errors and urgency never borrow the brand colour.
4. Every status has an icon and a word.
5. Text is ink; colour is not emphasis.
6. Cards lift off the page; tappable things have a 3:1 edge.
7. Dark theme is designed, tested at minimum brightness, and checked with APCA.
8. New colours enter only through the token file, with a stated role, a contrast check
   in both themes, and a decision record.

### 20.3 Field lessons (from building and reviewing a real product)

| What went wrong | Principle it produced |
|---|---|
| Crimson brand used for header, footer, links and errors: red meant everything | Accent for action only; neutral chrome; errors in a different hue |
| Card colour equal to page colour (1.00:1); control edges at 1.3:1 | Surface must differ from ground; tappable edges 3:1 or more, checked by a lint |
| Error text in red | Errors are a tinted panel, an edge, an icon and ink text |
| Urgency shown by colour | Urgency by icon shape, weight and word; works in greyscale |
| A second brand colour (turmeric yellow) proposed | Rejected after culture and semantic checks: sale and wedding connotations, saffron drift, yellow means caution |
| Colours built by string maths on CSS variables | Invalid CSS; colours come from tokens, literal values only outside the DOM |
| Contrast ratios treated as visual hierarchy | Contrast is a floor; hierarchy is size, weight, position and scarcity |
| A canvas library given CSS variables | Libraries that parse colour as data need literal values |

---

## 21. Checklists

### 21.1 Deriving the brand colour

- [ ] Brief written: personality (Aaker dimension), product type, audience, markets, media
- [ ] Category audit plotted in OKLCH, empty regions marked
- [ ] 8 to 15 candidates across 3+ hue families, with chroma and lightness variants
- [ ] Meaning filter applied as a filter, with the evidence grade understood
- [ ] Culture check in every market, with partner colours
- [ ] Feasibility: button, text, dark theme, colour vision deficiency, gamut, print, small size, semantic collision
- [ ] Distinctiveness and confusion tested with category buyers
- [ ] Decision recorded with rejected candidates and reasons
- [ ] Trademark plan if the colour is a core asset

### 21.2 Building the system

- [ ] Roles defined; components use role tokens only
- [ ] Brand colour's interface role narrowed if needed (lightness adjusted, hue kept)
- [ ] Scales built in a perceptual space; step jobs and contrast documented
- [ ] Tinted neutral ramp of 8 to 12 steps; page and card differ
- [ ] Step-distance contrast table published and linted
- [ ] Pairing matrix with measured ratios
- [ ] Semantic colours distinct from the brand, each with icon and word
- [ ] States as step offsets; focus 3:1
- [ ] Dark theme tones per role; APCA checked
- [ ] Gradients in OKLCH or OKLab, three colours at most
- [ ] Data palettes: categorical (ordered, lightness-varied), sequential, diverging
- [ ] Greyscale and colour-vision-deficiency simulation passed
- [ ] Typefaces chosen for voice, legibility, scripts, licence; pairing rules written
- [ ] Specs for every medium, matched on proofs
- [ ] Principles written (section 20) and stored with the tokens

### 21.3 Every new screen

- [ ] Accent used only for the brand and the one primary action
- [ ] Text 4.5:1, large text 3:1, edges and meaningful graphics 3:1
- [ ] No meaning by colour alone
- [ ] No coloured text on coloured background outside the matrix
- [ ] Works in greyscale, in simulation, in dark theme

---

## 22. Research record: sources read, sources that failed, open gaps

This guide was built from full readings of the sources below, not from search snippets.
Where a source could not be read, that is stated, and claims that depended on it are
graded down or marked unverified.

### 22.1 Read in full or in substantial part

**Colour science and spaces**
- Evil Martians, "OKLCH in CSS: why we moved from RGB and HSL" (2025 revision)
- Bjorn Ottosson, "A perceptual color space for image processing" (Oklab)
- Tailwind CSS v4.3 colour documentation (full OKLCH palette values)
- Wikipedia: Color theory, Color scheme, Johannes Itten, Josef Albers, Munsell color
  system, Contrast effect, Theory of Colours, Gamut, Pantone, Color symbolism, Basic Color
  Terms, Colour trade mark, Qualitex v. Jacobson, Nestle v Cadbury, Color blindness
  (partial)
- Worqx, Itten's colour contrasts; proportion and intensity

**Design systems**
- Radix Colors: understanding the scale; composing a palette
- Refactoring UI: building your colour palette
- Stripe: designing accessible colour systems (2019)
- Carbon: colour overview; colour usage; data visualisation palettes
- Material Color Utilities (source code): colour spaces and extraction concepts;
  `color_spec_2025.ts`, `color_spec_2026.ts`, `dynamic_scheme.ts`, scheme classes
- Material Components Android: Dark theme and Color documentation
- Android Developers: Material 3 in Compose, colour scheme
- Adobe Leonardo: README, contrast-colors package, theme and API pages
- Adobe Spectrum: colour system
- Lyft coloralgorithm (ColorBox) README
- Primer (GitHub): colour overview and usage
- GitLab Pajamas: brand colour, product colour, data visualisation colour
- web.dev: prefers-color-scheme

**Accessibility and colour vision**
- W3C WCAG 2.2 Understanding: 1.4.3 Contrast (Minimum), 1.4.11 Non-text Contrast, 1.4.1
  Use of Color
- APCA: apca-w3 README; "Why APCA"
- Okabe and Ito: Color Universal Design
- Datawrapper (Lisa Charlotte Muth): colour blindness parts 1 and 2; which colour scale
  to use
- Claus Wilke, *Fundamentals of Data Visualization*: colour basics; colour pitfalls

**Gradients**
- Josh W. Comeau: make beautiful gradients
- MDN: CSS gradients (first portion verbatim)
- Chrome Developers: high-definition CSS colour guide (most of it verbatim)

**Brand, psychology, culture**
- Elliot 2015, "Color and psychological functioning", Frontiers in Psychology (first
  portion verbatim, rest summarised)
- Singh 2006 abstract (Emerald)
- A 2022 Copenhagen Business School master's thesis replicating red and blue logo effects,
  whose literature review summarises Labrecque and Milne 2012, Bottomley and Doyle 2006
  and Gorn et al. 1997
- Ehrenberg-Bass Institute: "Brands of distinction" (Romaniuk)
- ANA digest on distinctive brand assets (2025)
- HackerNoon opinion piece on measuring distinctive assets (treated as opinion)
- UKTI exporters' blog on colour (2015)

**Typography**
- Butterick, *Practical Typography*: mixing fonts, font recommendations, system fonts,
  typography in ten minutes, colour, font basics, point size, line length, line spacing
- Smashing Magazine (Bonneville, 2010): best practices of combining typefaces

**Brand guides**
- Mailchimp brand assets
- Spotify developer design guidelines

### 22.2 Could not be read (blocked, script-rendered or not found)

| Source | Result | Effect on this guide |
|---|---|---|
| Material Design 3 site (m3.material.io) and the "science of colour" article | Rendered only with script | Replaced by Material's open-source code and Android docs |
| Apple Human Interface Guidelines (colour, dark mode) | Script-rendered | Not cited |
| Material 2 dark theme page | Script-rendered | The often-quoted #121212, overlay percentages and 87/60/38% text opacities are **not** used here |
| Atlassian colour and dark mode pages | Empty or 404 | Not cited |
| IBM Design Language colour | Script-rendered | IBM proportion rules not verified |
| Google Fonts Knowledge (pairing, choosing type) | Script-rendered | Typeface selection criteria graded C |
| Lyft "Re-approaching color" article; all Medium articles (Nate Baldwin on Leonardo) | Timeout or 403 | Replaced by the GitHub READMEs |
| Labrecque and Milne 2012 full text | Too large or paywalled | Findings taken from a replication's literature review; graded B |
| Aslam 2006 cross-cultural review | 403 | Culture table graded C |
| Elliot and Maier 2014, Annual Review of Psychology | 403 | Elliot 2015 used instead |
| Romaniuk primary papers; Marketing Week interview | 403 or bot-blocked | Grid and principles from the Ehrenberg-Bass article; numeric thresholds unverified |
| Pantone's own explainer | 403 | Wikipedia used |
| Shopify Polaris colour; LinkedIn brand palette; Spotify main brand site | Redirect, 404 | Not cited |
| colorsystem.com (Goethe, Itten) | 401 | Goethe and Itten proportion numbers not verified |
| US National Eye Institute colour blindness page | DNS failure | Okabe-Ito, Datawrapper, Wilke and Wikipedia used |

### 22.3 Open gaps worth closing

1. The full Labrecque and Milne 2012 paper, for the exact effects of saturation and value
   on each personality dimension.
2. Aslam 2006, for a rigorous cross-cultural table, plus primary research for Indian
   regional markets.
3. Romaniuk's colour chapter in *Building Distinctive Brand Assets* (2018), for
   colour-specific fame and uniqueness data.
4. Apple HIG and the Material 3 colour pages, read in a browser, to confirm current dark
   theme guidance.
5. A verified source for Itten's proportion numbers and the origin of 60-30-10, or a
   decision to retire both.
