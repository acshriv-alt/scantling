# The Design Bible

*A portable standard for designing, redesigning and building any website or web app.
Version 1.0, 11 December 2026.*

Written for any agent or designer picking up a web project cold. It consolidates
three things: the research playbooks (NN/g, GOV.UK, NHS, WCAG 2.2, Android, Carbon,
Atlassian, Google Web Vitals), a full design system that was built and enforced, and
the lessons from owner reviews that rejected work which followed the research on
paper but failed in front of a real user. Every rule here was either sourced or paid
for.

---

## Contents

0. [How to use this guide](#0-how-to-use-this-guide)
1. [Scope: what this guide covers and what it does not](#1-scope-what-this-guide-covers-and-what-it-does-not)
2. [The twelve laws](#2-the-twelve-laws)
3. [Before anything is drawn](#3-before-anything-is-drawn)
4. [Structure: pages, navigation, flows](#4-structure-pages-navigation-flows)
5. [Section anatomy: what is included, what is not](#5-section-anatomy-what-is-included-what-is-not)
6. [Attention and hierarchy](#6-attention-and-hierarchy)
7. [Screen copy](#7-screen-copy)
8. [The visual system: tokens](#8-the-visual-system-tokens)
9. [Colour](#9-colour)
10. [Typography](#10-typography)
11. [Space, layout, shape, elevation, motion](#11-space-layout-shape-elevation-motion)
12. [Affordance: shape means tappable](#12-affordance-shape-means-tappable)
13. [Components and states](#13-components-and-states)
14. [Mobile, performance and accessibility floors](#14-mobile-performance-and-accessibility-floors)
15. [Trust, safety and privacy](#15-trust-safety-and-privacy)
16. [Brand and logo](#16-brand-and-logo)
17. [Process, verification and governance](#17-process-verification-and-governance)
18. [The lessons ledger: mistakes that became rules](#18-the-lessons-ledger-mistakes-that-became-rules)
19. [Checklists](#19-checklists)
20. [The project sheet: fill this in per project](#20-the-project-sheet-fill-this-in-per-project)
21. [Sources](#21-sources)

---

## 0. How to use this guide

### 0.1 Three strengths of instruction

| Word | Meaning | How to deviate |
|---|---|---|
| **Rule** | Holds on every project. Accessibility floors, honesty, the token discipline | Only with a written reason next to the exception, in the code or the decision log |
| **Default** | The right answer unless the project sheet (section 20) says otherwise | Record the project's value in the project sheet once, then follow it everywhere |
| **Avoid** | A known failure. Each one is in the lessons ledger (section 18) | Do not, unless the project sheet names it as a deliberate exception |

Where this guide gives a number (14px, 44px, 4.5:1, 6 words), the number is the
rule. "Small", "readable" and "enough" are not standards.

### 0.2 Order of operations for an agent

1. Read the project's own design system and decision log, if they exist. A project
   decision beats a Default here. It never beats a Rule unless it says why.
2. Fill in, or read, the project sheet (section 20).
3. For a new build or redesign: sections 3 and 4 before any pixel. Structure first.
4. For a single screen or component: sections 5, 6, 7 and 13 for that thing.
5. Before calling anything done: section 17.3 (verification) and the checklists in
   section 19.

### 0.3 Precedence when rules collide

1. Safety, honesty and the law (section 15).
2. Accessibility floors (section 14).
3. The user's task on this screen (laws 1 and 2).
4. The project's recorded decisions.
5. Brand expression.
6. Novelty. Last, always.

---

## 1. Scope: what this guide covers and what it does not

### 1.1 Included

| Area | Covered for |
|---|---|
| Discovery and audit | New builds and redesigns |
| Information architecture | Public sites and signed-in apps, one-sided and two-sided products |
| Section anatomy | Every common page part, with explicit include and exclude lists (section 5) |
| Screen copy | Headings, rows, status, buttons, errors, empty states |
| Visual system | Colour, type, spacing, radius, elevation, motion, icons, light and dark |
| Components and states | Buttons, forms, lists, cards, sheets, tabs, tags, every state a screen has |
| Floors | Mobile, performance budgets, WCAG 2.2 AA |
| Trust | Free services, sensitive data, people under stress |
| Brand | Logo system and originality checks, at the level an engineer-designer needs |
| Governance | How to keep a system from drifting: tokens, gallery, lint checks, review loops |

### 1.2 Not included, and where to go instead

| Area | Why not here | Where |
|---|---|---|
| Marketing strategy, pricing, positioning | A design guide cannot set them; it asks for them (section 3.2) | The product owner |
| Illustration and photography craft | Taste work, not rules. Section 16.4 covers only what imagery must not do | A specialist |
| Native mobile apps (iOS, Android) | Platform rules differ (navigation stacks, system controls) | Apple HIG, Material 3 |
| Data visualisation in depth | Its own discipline. Section 13.9 sets the minimum | A charting standard |
| Email template engineering | Rendering quirks are technical. Section 13.11 covers design only | Email client test tools |
| Internationalisation and right-to-left | Touched on (fonts, scanning direction) but not specified | W3C i18n guidance |
| Legal advice | Privacy and trademark points are prompts to check, not opinions | A lawyer |
| Games, editorial magazines, art portfolios | Different goals; many rules here (one primary action, tool first) do not fit | Genre references |
| Copywriting for persuasion | This guide writes labels and instructions, not sales copy | A copywriter |

---

## 2. The twelve laws

If an agent reads nothing else, it reads these.

1. **Every page has one job.** If you cannot say it in one sentence, do not design
   the page yet. One primary action per screen.
2. **The tool comes first.** When the visitor arrives with a task, the first thing
   they see is the task (an input, a status, an answer), not a pitch about it.
   Explanation goes below or on its own page.
3. **Structure before style.** A redesign rethinks pages, navigation, flows and
   content order. New fonts, colours and a logo on the old structure is a restyle,
   and calling it a redesign is a failure. Never defer structural change silently.
4. **Familiar beats clever.** Users spend their time on other sites (Jakob's law).
   Innovate in brand and content, never in basic patterns or labels.
5. **Headings are labels; rows name things; status is a tag.** No question or
   sentence as a heading. A list row's title is the subject. Status is one word with
   an icon, from a fixed vocabulary.
6. **The most important thing is the largest and darkest.** At most three type
   sizes and two big elements per screen. Hierarchy is the order of attention, not a
   contrast ratio.
7. **Shape means tappable.** Anything with a box, pill, border or fill can be
   pressed. Anything that cannot be pressed has no shape. Status never looks like a
   button.
8. **Colour has one meaning per role, and never carries meaning alone.** The accent
   is for action. Every status pairs colour with an icon and a word.
9. **Tokens or nothing.** No raw colour, size, radius, shadow or duration in a
   component. Values come from one source of truth, mirrored and checked.
10. **Every screen has more than one state.** Loading, empty, error, partial,
    offline and expired are designed, not discovered in production.
11. **Floors are numbers.** Text 14px minimum, body 16px or more, touch targets
    44px, contrast 4.5:1 for text and 3:1 for control edges, design at 360px first.
12. **A rule that is not enforced will come back.** Every review finding is
    generalised to the whole site, written into the system, and, where a machine can
    check it, turned into a check that fails the build.

---

## 3. Before anything is drawn

### 3.1 The one-sentence test

Write, for the site and for each page: *"This page lets [who] [do what] so that
[outcome]."* If two people give different sentences, resolve that before design.

### 3.2 Questions for the product owner (minimum set)

Ask these in one session. Write the answers into the project sheet (section 20).

| Topic | Questions |
|---|---|
| Goal | What is the single most important thing the site must do? What number says it worked in 6 months? |
| Users | Who arrives, from where (search, forwards, ads), on what device and network, in what state of mind (calm, comparing, stressed)? |
| Sides | Is the product two-sided (buyers and sellers, requesters and helpers)? Which side does the default page serve? |
| Action | What is the primary action? The secondary one? What happens after each? |
| Proof | What real proof exists (numbers, names, partners)? What is not true yet and must not be implied? |
| Brand | Three adjectives to feel, three never to feel. What may not change? |
| Language | Which scripts, now and within a year? |
| Constraints | Platform, budget, deadline, legal (privacy law in each market), who approves |
| Redesign only | Why now? What is broken? Which pages bring traffic? Which URLs change? |

### 3.3 Redesign: audit before you design

Inventory every route with its job and a verdict: keep, merge, rewrite, delete.
Audit against this guide section by section and measure, do not estimate:

- route count and which routes overlap in job;
- text under 14px, controls under 44px, links under 24px, per page;
- contrast of text, control edges, and card against page;
- missing states (no loading, no error, no empty);
- metadata, sitemap, robots, structured data;
- what each page says above the fold at 360px and 1440px.

Then list what **stays as an idea, not as an element**: the product's best ideas
survive the redesign even when every pixel changes.

### 3.4 Research means reading sources

Five search snippets are not research. Read the primary pages (standards bodies,
government design systems, peer products in the same category) and cite them. And
before researching, check what the project already wrote down: a playbook that was
read once and never applied is the commonest gap.

### 3.5 Record decisions

Every choice that a later agent might reopen (colour roles, navigation shape, a
rejected direction and why) is written down with its date, its reason, and the
condition under which to revisit it. Rejected ideas are recorded too, so they are
not proposed again.

---

## 4. Structure: pages, navigation, flows

### 4.1 Sitemap

- Fewer, stronger pages. Merge any two routes whose jobs overlap.
- The navigation mirrors the sitemap. If a page does not fit cleanly, fix the
  sitemap, not the menu.
- Every retired URL redirects (301, one hop, carrying the query string) to its new
  home. None 404s, none goes to the home page by default. The redirect list is a
  test.

### 4.2 Public site versus signed-in app

They share one design system and one header, but not one structure.

| | Public site | Signed-in app |
|---|---|---|
| Purpose | Explain, convert, answer | Do, check status, manage |
| Navigation | Top bar on desktop; labelled "Menu" on phones | 3 to 5 tabs: bottom bar on phones, top bar on laptops |
| Home | The tool, then proof and explanation | Status first, then tasks |
| Density | Spacious | Compact, scannable rows |
| Pages | Home, task pages, about, contact, questions, legal | Home, the main task, activity or history, profile ("You") |

### 4.3 Navigation rules

- Plain labels a new user understands: "Pricing", "Find donors", "Questions",
  "Contact". Never "Explore", "Solutions" alone, "Info", "Hub".
- Top level 5 to 7 items at most. App tabs 3 to 5.
- Show the current place with weight or an underline, not colour alone.
- Keep the primary action visible outside any menu.
- One job per button: "Sign in" and "Join" are two doors, not "Login / Register".
- Signed in, the top bar may carry the user's live status (a chip that opens its
  controls). Then that status is not repeated as a card on the home page.
- No bell, avatar or raised centre button unless the project sheet justifies one.
  Each is a pattern borrowed from other apps that adds a place to look.

### 4.4 Two-sided products: two front doors

One page cannot have two primary actions of equal weight. Decide which side the
default page serves; give the other side a visible secondary door with its own
page, its own pace and its own proof. Demand side is usually fast and stressed;
supply side is a slower, persuasive journey.

### 4.5 Flows

- Ask for sign-in as late as possible. Let people build the thing (a request, a
  cart, a draft) first, hold it on the device, and authenticate at the end.
- One decision per step. No choice that does not change the outcome.
- Say what happens next and how long it takes, at every step.
- Never dead-end. Every failure offers the next best action.
- Shared links open a real page for signed-out visitors, showing only what is safe
  to show publicly, with the action that brings them in and back to the same page.

---

## 5. Section anatomy: what is included, what is not

Each block below is a section of a page or a recurring surface. **Include** is what
it must or may carry; **Exclude** is what must not be there. Exclusions are as
binding as inclusions: most review failures were something present that should not
have been.

### 5.1 Top bar (header)

| Include | Exclude |
|---|---|
| Standard wordmark or logo, top left, linking home | A special one-off logo variant that clips at 390px |
| Primary navigation (desktop) or a labelled "Menu" button (phone) | An unlabelled hamburger on desktop where there is room |
| The one primary action, if the page does not already show it | A second copy of an action the page itself already asks for |
| Signed in: the user's status as a tappable chip | Avatar, bell, search icon with no search behind it |
| Safe-area padding on fixed bars | Brand colour as the bar's background (makes the accent mean everything) |
| A skip-to-content link as the first focusable element | Marketing links inside the signed-in app bar |

### 5.2 Mobile menu

| Include | Exclude |
|---|---|
| The same items as desktop navigation, in the same order | Items that exist only in the menu with no other route |
| Large rows (44px+), one tap each | Nested menus more than one level deep |
| The primary action kept outside the menu | Animations that delay the first tap |

### 5.3 Bottom tab bar (signed-in app, phones)

| Include | Exclude |
|---|---|
| 3 to 5 tabs, each an icon plus a word | Icon-only tabs |
| The current tab marked by weight or shape, not colour alone | A raised or floating centre button |
| Safe-area inset; only its own height reserved below content | Badges that count things the user cannot act on |

### 5.4 Hero (first screen of a public page)

| Include | Exclude |
|---|---|
| For a tool: the input or action itself, answering in place | A pitch above the tool for visitors who arrived with a task |
| A headline: outcome, plain words, 6 to 12 words | "Welcome to", "The future of", "Innovative solutions" |
| One line of subtext at most above a tool | Two primary actions of equal weight |
| One primary action; a secondary as a text link | Auto-rotating carousels, autoplay video with sound |
| Friction reducers that are true ("Free. No sign-in to check") | Diagrams explaining the machinery before the visitor cares |
| Works at 360px with the action above the fold | Announcements ("We have a new name") on the home page |
| | Stock photos, small print for the other side of a two-sided product |

### 5.5 Home page below the hero (public)

| Include | Exclude |
|---|---|
| In this order: how it works (3 steps), the promises, proof, the second door, top questions, a final action | Live counters that will show zeros or tiny numbers. A zeroed scoreboard says "nobody uses this" |
| Real proof only: numbers that are true today, named people with consent | A second copy of a page that exists elsewhere (stats, FAQ) |
| One signature element unique to the product (a diagram, a mark in use) | Benefit cards with icons and no claims |
| | Vague claims: "world-class", "trusted by thousands" without the number |

### 5.6 App home (signed in)

| Include | Exclude |
|---|---|
| Status first: what is happening now and what needs me | A heading that repeats the tab label |
| Tasks as rows, newest or most urgent first | Status written as a paragraph in a callout |
| One tip or prompt at most | Controls that already live in the top-bar status chip |
| Empty state that says what goes here and the one action that fills it | Dashboard tiles of numbers the user did not ask for |

### 5.7 Lists and rows

| Include | Exclude |
|---|---|
| Leading icon or badge; title is the subject (the hospital, the order, the setting) | A sentence as a title ("Donors are being asked.") |
| One line of supporting text, clipped to one line | "Label: thing" prefixes in titles |
| Status tag or value at the end | Two-line metas, paragraph helpers |
| A chevron and a full tappable row when it opens something | A chevron or border on rows that open nothing |
| The subject as the boldest, darkest text in the row | Status bolder than the subject |
| Divided rows when inside a card (no box per row) | Cards for many items of one kind: lists scan better |

### 5.8 Cards

| Include | Exclude |
|---|---|
| A group of related content that lifts off the page (surface differs from page, quiet shadow) | Card colour equal to page colour (1:1 contrast, invisible grouping) |
| A clear title naming the group | A card per item in a long list |
| A visible edge at 3:1 or more only if the whole card is tappable | Cards nested in cards |

### 5.9 Status

| Include | Exclude |
|---|---|
| An icon plus one word, from a fixed vocabulary of at most six words per object | A pill, box or fill: status must not look like a button |
| Adjectives or states: Live, Matched, Waiting, Met, Closed, Expired | Verbs and sentences ("We are asking donors now") |
| Placement next to the thing it describes | A page inventing its own status word |
| Differences in icon, weight and word that survive greyscale | Colour as the only difference, red for urgency if red is the brand |

### 5.10 Settings and profile ("You")

| Include | Exclude |
|---|---|
| The person's name as the heading, not the tab label | "Profile" or "You" repeated as the heading |
| Settings as rows: label, current value under it, row opens the editor | A grid of values with a separate "Change" button |
| Short groups under short headings, 10 to 15 items per screen at most | Rarely-used details (password, delete account) on the main screen: they go in the edit page |
| Sign out, invite, how we reach you | Status flags written as paragraphs |

### 5.11 Detail page (one item)

| Include | Exclude |
|---|---|
| State first (status tag, key fact), then actions, then history | Explanations of the system above the item |
| One primary action, sticky at the bottom on phones | Secondary actions styled as primary |
| Sensitive data only after the consent step that unlocks it | Contact details in the public view |

### 5.12 Forms

| Include | Exclude |
|---|---|
| Visible labels above fields, sentence case | Placeholder-only labels |
| "(required)" in quiet text, or mark the optional ones | Red asterisks as the only signal |
| Correct input types and keyboards (tel, email, numeric) | Fields that are not needed to complete the job |
| Inputs at 16px on touch devices (stops iOS zoom) | Inputs under 16px |
| Inline errors: tinted panel, edge, icon, plain text saying what to do | Red text alone as an error |
| A stepper that is a real progressbar for multi-step forms | A bar that is only drawn |
| What happens after submit, said before submit | Submit buttons labelled "Submit" |

### 5.13 Buttons and links

| Include | Exclude |
|---|---|
| One filled primary per screen; secondary with a full-ink 3:1+ edge; tertiary as accent-coloured words | Grey text in a faint box; grey text with no box |
| Verb plus outcome, sentence case, short enough not to wrap | Title Case, trailing arrows, exclamation marks, two-line labels |
| Heights 44, 48, 52 | Any button under 44px tall |
| Loading keeps the label and width | Lowering opacity for disabled (reads as a slow repaint); use a disabled colour |
| A "danger" style for destructive intent only | Danger used as "a stronger primary" |

### 5.14 Empty states

| Include | Exclude |
|---|---|
| An icon, a title of 5 words or fewer, one line, at most one action | Dead ends |
| Positive and specific: what goes here, how to fill it | Jokes, illustrations that take the screen, paragraphs |

### 5.15 Loading

| Include | Exclude |
|---|---|
| A skeleton shaped like the coming content, after about 300ms | Spinners on whole routes, blank pages |
| A loading file for every route | Layout shift when content arrives |

### 5.16 Errors, offline, 404

| Include | Exclude |
|---|---|
| What happened, in plain words; what to do next; a way out | Stack traces, error codes as the message |
| Offline: last known data with its time, queued action if safe | Pretending to have sent something that was not sent |
| 404: search or the key links | A 404 for any URL that used to exist (redirect it) |
| An error boundary per app area | One global white screen |

### 5.17 Sheets and modals

| Include | Exclude |
|---|---|
| Bottom sheet on phones, centred modal on desktop | Blur (backdrop-filter): expensive on low-end phones |
| One scrim token, a title that is a label, one primary action | Modals on first visit, modals asking for permissions before use |
| Focus trapped, Escape closes, focus returns | Nested modals |

### 5.18 About

| Include | Exclude |
|---|---|
| Who runs it (a real name), why, how it is funded | Mission statements with no person behind them |
| What the service will never do | Stock team photos |
| How to contact and how to report misuse | Contact buried in About when a contact page is needed |

### 5.19 Contact

| Include | Exclude |
|---|---|
| Its own page with the form at the top | An intro longer than one line above the form |
| Expected response time, other channels | A form whose fields have no programmatic label |

### 5.20 Questions (FAQ)

| Include | Exclude |
|---|---|
| Questions as written by users (an FAQ question may be a question) | One long page with no in-page navigation |
| Grouped by audience or task; structured data for FAQ | Marketing disguised as questions |

### 5.21 Sign in and join

| Include | Exclude |
|---|---|
| The fewest fields; social sign-in where the audience has it | Sign-in before the user has a reason (put it last in the flow) |
| Return to where the user was, with their draft intact | Two jobs on one button |

### 5.22 Footer

| Include | Exclude |
|---|---|
| Second navigation grouped by intent with plain group labels | Clever group names |
| Legal links, theme choice (Auto, Light, Dark) on one row | Brand colour band as background |
| The trust line (for example "We never ask for money") | Space reserved below it beyond the tab bar's height |

### 5.23 Legal pages

| Include | Exclude |
|---|---|
| Plain-language summary first, then the full text | Headings that overflow at 360px |
| Every third-party service named, before it is used | Title Case section headings |

### 5.24 Share surfaces (social preview, link card, OG image)

| Include | Exclude |
|---|---|
| Treated as a first-class page: many first visits arrive from a forward | A generic logo-on-colour card |
| What it is, the one fact that matters, the trust line | Colour pairs that read as an offer or a sale in the market's culture |

### 5.25 Notifications, email, SMS

| Include | Exclude |
|---|---|
| Same hierarchy as a screen: what, where, by when, one action | Marketing in transactional messages |
| A fallback channel when the first does not reach | Promises the system does not keep (for example "urgent alerts bypass limits" when they do not) |

---

## 6. Attention and hierarchy

### 6.1 How people look

- People scan. Without structure they fall into an F-pattern and miss content.
  Headings that carry meaning alone produce the better layer-cake scan.
- The first two words of a heading, link or bullet get most of the attention.
  Front-load.
- Sparse pages read along a Z: logo top left, action top right or bottom right.

### 6.2 Tools, in order of strength

Position (top, left in LTR), size, weight, colour and contrast, isolation (white
space), grouping (proximity), motion (sparingly).

### 6.3 Rules

- **At most three type sizes and two big elements per screen.**
- **The subject is the largest and darkest.** Status, time and meta are smaller and
  quieter. Never bold the status over the subject.
- **One primary action per viewport.** Everything else is visibly secondary.
- **Squint test:** blur your eyes at the screen. What stands out must be what
  matters. Contrast ratios do not test this; only looking does.
- **Five-second test:** a new person sees the page for five seconds. They must be
  able to say what it is, who it is for and what they would tap.
- **No repetition.** A heading that repeats the tab label, a status shown in the
  bar and again on the page, an intro restating the heading: each one costs
  attention and says nothing.
- **Flags, not paragraphs.** A state is a short flag ("Ready", "Paused until 4
  Jan"), not a sentence in a box.
- **Break the rhythm only to signal importance**: a band, a large number, a quote.

---

## 7. Screen copy

An app is scanned, not read. These rules make it scannable, and a machine can check
most of them (section 17.4).

### 7.1 Headings

- A noun phrase a new user understands. "Requests near you", not "Asking you".
  "Health check", not "Can you give today?".
- Sentence case. No question mark, no full stop.
- Section heading 6 words at most; page title 8 at most.
- Impersonal and specific: "Notifications", not "Notify me". Never vague ("Worth
  knowing", "Info", "More").
- Name the thing people look for: users search for the word on the thing (a
  receipt filed under "Info" is not found).

### 7.2 Rows

- The title names the subject. No sentence, no "Label: thing" prefix.
- One line of meta. Explanations go on the detail page.

### 7.3 Status vocabulary

- A fixed list per object, at most six words, adjectives or states. Defined once in
  code, never written by a page.
- If a seventh word seems needed, that is a design decision, recorded.

### 7.4 Buttons

- Verb plus outcome: "Alert donors near me", "Save address". Never "Submit", "OK",
  "Click here".
- Sentence case, no arrows, no exclamation marks, no wrapping.

### 7.5 Body text

- Sentences 20 words or fewer; paragraphs 3 sentences or fewer; reading age 9 to 11
  for public and health contexts.
- One word per concept across the product. Keep a glossary: do not mix "request",
  "appeal" and "need".
- Narrate nothing. Copy that describes system state ("We are now asking donors in
  your area") is a status tag in disguise.

### 7.6 Tone

- Calm, direct, warm. No exclamation marks in chrome. No celebration on an
  emergency or stressful flow.
- Errors say what to do next.
- Never write promises the system does not keep. Check the code before writing a
  guarantee.
- Typography in copy: curly quotes, a real ellipsis character, no em dash if the
  project bans it.

---

## 8. The visual system: tokens

### 8.1 One source of truth

- Colour, type, spacing, radius, elevation and motion live in one token file. Any
  other place (CSS variables, email, manifest) mirrors it by the same names and
  values.
- A check fails the build if the mirrors drift, or if a deleted token set comes
  back.
- **No raw value in a component.** If the value is missing, add a token with a
  comment naming its role, then use it.
- Lint for raw hex values per file and hold the count to a ratchet: it only goes
  down.

### 8.2 Tokens are roles, not looks

Name tokens by role (`primary`, `ink2`, `lineField`, `critical`), and document the
role. When a brand changes, roles survive and values change. If legacy names no
longer match their colour, read the role in the documentation and rename when you
can.

### 8.3 Themes through tokens only

- Light and dark are two value sets behind the same token names (CSS variables).
  Components never branch on theme. A component needing a different dark value
  needs a new token.
- Apply the reader's theme choice before first paint (no flash).
- Places outside the DOM (email HTML, manifest, theme-color, canvas libraries,
  generated images) take literal values from the light set, never CSS variables.
- Never build colours by string maths on a token (appending alpha to a variable is
  invalid CSS).

### 8.4 Primitives

- New UI is built from a primitives layer: page shell, heading and text (the only
  things that set a font size), button, icon, field and controls, chip, tag, card,
  callout, sheet, tabs, stepper, list row, key-value, stat, empty state, skeleton.
- No page sets its own max width, font size, radius or shadow.
- Primitives do not take a free `style` prop; they take a named escape hatch whose
  uses can be grepped. A growing list means a primitive needs extending.
- A living gallery route renders every primitive in every variant and state. Open
  it before building anything; add a new pattern there before using it.
- **Built is not used.** Count how often each primitive is used. A status tag
  used in 2 files while 20 pages hand-write status is a failure of the system, and
  the fix is a check or a rule, not a reminder.

---

## 9. Colour

### 9.1 Roles

| Role | Rule |
|---|---|
| Ground (page) | Neutral, slightly warm or cool, never pure white or pure black for text-heavy pages |
| Surface (card) | Must differ from the ground. Equal values make cards invisible |
| Ink | Text in 3 to 4 steps: heading, body, hint, decorative-only (never text) |
| Accent | The brand and the primary action. Nothing else |
| Yes / success | One colour, always with a tick or a word |
| Error / destructive | A tinted panel, an edge, an icon, ink text. Must not be confusable with the brand |
| Not yet / paused | An outline or neutral, not another hue |
| Critical urgency | Carried by shape, weight and word (it must survive greyscale), not by borrowing the brand colour |

### 9.2 Ratios

- 60-30-10 as a guide: about 70 ground, 15 ink, 10 accent, 5 success on a screen.
  If the accent is in the header band, the footer band and every link, it means
  nothing.
- Chrome (header, footer) is neutral. Brand colour in chrome makes the accent mean
  "everything".

### 9.3 When the brand colour is red

Red means danger to most people and urgency in most categories. If red is the
brand:
- red is the mark and the primary action only;
- errors use a different hue (an amber-brown or brick), with an icon and ink text;
- urgency is hueless (solid ink, a distinct icon shape, the word);
- red is never a status.

The general rule: **one colour, one meaning.** If the brand colour collides with a
semantic colour, the semantic role moves.

### 9.4 Semantic triplets

Every semantic family ships as soft (panel background), base (edge or fill) and ink
(text on soft). Use all three from one family together; then text contrast is
correct by construction.

### 9.5 Contrast (WCAG 2.2 AA, plus what review taught)

| Pair | Minimum |
|---|---|
| Body text | 4.5:1 |
| Large text (24px+, or 18.66px bold) | 3:1 |
| Edge of anything tappable, icons that carry meaning, focus rings | 3:1 (aim for 4:1) |
| Card surface against page | Must not be 1:1. Lift with a value step plus a quiet shadow |
| Hint text | Still 4.5:1. Decorative ink is never used for text |

A check should fail if surface equals ground or the field edge falls under 3:1 in
either theme.

### 9.6 Never colour alone

Status, urgency, eligibility, errors and the current navigation item always carry
an icon or a word or a weight as well. Test in greyscale and with a colour-blindness
simulator.

### 9.7 Categorical colour

Things that need a colour per category (chart series, categories) get fixed
mappings, taken in order, never recoloured per page. A fact that must never be
ambiguous (a blood group, an account type) is safer as ink on paper than as a
colour per value. Third-party brand colours appear only inside that brand's own
mark.

### 9.8 Culture

Check colour pairs against the market's associations. Red with yellow reads as a
festival sale or a wedding card in India; saffron is politically coded; yellow
means caution. Run this check on share cards especially.

---

## 10. Typography

### 10.1 Families

- One family is usually enough; two at most. Three weights at most (400, 600, 700).
- Choose for every script the product will need within a year, now. An Indic
  product picks a family with Devanagari (and others) from day one.
- Self-host, subset, `font-display: swap`, preload only what the first screen uses.
  Each added weight or script is a file on a slow phone: justify it.

### 10.2 Floors and settings

| Property | Value |
|---|---|
| Body | 16px minimum, 17px recommended for reading |
| Any text a user must read | 14px minimum. Helper text at 12 or 13px is a defect |
| Inputs on touch devices | 16px (prevents iOS zoom) |
| Body line height | About 1.5 to 1.6 (more for Indic scripts) |
| Heading line height | 1.05 to 1.25 |
| Line length | 45 to 75 characters (`max-width: 65ch`) |
| Alignment | Left. No justified text. Centred only for 2 to 3 lines |
| Case | Sentence case everywhere. No uppercase labels |
| Heading tracking | Slightly negative (-0.005 to -0.02em); labels untracked |

### 10.3 The scale (Default; adapt the values, keep the shape)

| Step | Mobile | Desktop | Weight | Use |
|---|---|---|---|---|
| caption | 14 | 14 | 400 | Hints, tags, footers |
| small | 14 | 14 | 400 | Labels, metadata |
| body | 16 to 17 | 16 to 17 | 400 | Default text |
| lead | 19 | 19 | 400 | One line under a heading, row titles |
| h3 | 22 | 22 | 700 | Item titles |
| h2 | 24 | 32 | 700 | Section headings |
| h1 | 30 | 48 | 700 | Page titles |
| display | 40 | 64 to 84 | 700 | Heroes only |

- Large steps interpolate with `clamp()`; body sizes stay fixed (body growing on
  desktop only lengthens lines).
- Every font size in the product resolves to one step. Off-scale sizes are drift.
- Allow at most two documented exceptions (for example inputs at 16px, a signature
  element whose digits size with their box).
- Figures compared in a column use tabular numerals. Numbers with units are set
  consistently.

---

## 11. Space, layout, shape, elevation, motion

### 11.1 Spacing

8-point scale: 4 (icon to text only), 8, 16, 24, 40, 80. More space between groups
than within them.

### 11.2 Layout

- Design at 360px first, then 768, 1024, 1440.
- Page widths are a fixed set (for example 560 for a short form, 720 for content,
  960 for lists, 1160 to 1312 for landing). Only the page shell sets one.
- One gutter expression (for example `clamp(16px, 4vw, 32px)`).
- 12 columns on desktop, 4 on phones. Align to the grid.
- The page body never scrolls sideways. Tables scroll inside their own container.
- Long pages (FAQ, guides, legal) get in-page navigation.

### 11.3 Radius

A fixed scale of about six steps: 6 (tags, nested tiles), 8 (controls), 12 (cards),
16 (panels), 20 (sheets), pill. Map strays to the nearest step.

### 11.4 Elevation

Four steps only: card (resting), panel (raised), modal, sheet (shadow points up).
No invented shadows, no large shadows on scrolling lists.

### 11.5 Motion

- Three durations and one easing curve. Default: 80ms (press), 140ms (colour,
  opacity), 300ms (size, sheets); `cubic-bezier(0.32, 0.72, 0.16, 1)`.
- Animate transform, opacity, colour and size only. Never layout.
- Motion explains a change; it does not decorate.
- Reduced motion is honoured globally by one rule that collapses every animation,
  including future ones. Canvas effects (confetti) check it in code.
- Nothing flashes more than three times a second.

### 11.6 Icons

- **Emoji are not icons.** They render differently per platform, cannot take a
  colour, and screen readers read their names aloud. They are the strongest
  "assembled, not designed" signal.
- One icon library, three sizes (16, 20, 24), one stroke width.
- Meaningful icons have a text label or an accessible name; decorative ones are
  hidden from assistive technology.

---

## 12. Affordance: shape means tappable

The single most effective clarity rule from review. Users decide what to tap by
shape before they read.

- **Has shape, can be pressed:** buttons, chips, checkboxes, choice rows, list rows
  that open something, tappable cards. Each has a visible edge at 3:1 or more
  (aim 4:1, 1.5px), and rows that open something have a full-ink chevron and a
  bolder title.
- **No shape, cannot be pressed:** status, references, wait times, urgency,
  metadata, rows that open nothing (a flat tint at most, no edge, no chevron).
- **Text-only actions are accent-coloured words**, so they still read as actions.
  Grey words are never actions.
- **Secondary buttons are full ink with a real edge**, not grey text in a faint box.
- **Press feedback** is a slight scale (0.98) plus a background shift, never opacity.
- **No hover-only affordances.** A phone has no hover.
- When someone says "I cannot tell what to click", the cause is in the tokens and
  primitives, so fix it there and every page changes at once.

---

## 13. Components and states

### 13.1 Every screen's states

Design each one: ideal, loading, empty, partial, error, offline, permission denied,
expired or closed, and signed out (for shared links). A list has at least full,
empty and loading.

### 13.2 Buttons

One primary (filled accent), one secondary (outlined, full ink), one tertiary
(accent words), one danger. States: default, hover, focus (visible ring), active,
disabled (a disabled colour, not opacity), loading (label kept). Heights 44 to 52.

### 13.3 Forms

A field component owns label, hint, error and the ids that wire them
(`aria-describedby`). Errors carry `role="alert"`. Ask only what the job needs.
Prefill what is known (location by tap, not by typing, when the user permits).

### 13.4 Lists

Rows, not cards, for items of one kind. Whole row is the target. Meta clipped to
one line by the component, so a page cannot break it.

### 13.5 Tags versus chips

A chip is interactive (filters, choices) and has shape. A tag is not interactive
and has no shape: icon and word.

### 13.6 Cards versus callouts

A card groups. A callout means something (information, warning, error) through its
semantic triplet. Neither is used to hold status that a tag could carry.

### 13.7 Sheets

Bottom sheet on phones, modal on desktop. Used for focused, short decisions (pause
for how long, confirm a destructive step), opened from the control that owns the
state.

### 13.8 Key-value and stats

Key-value renders a real description list so each value is read with its label.
Stats set digits in tabular figures.

### 13.9 Charts (minimum)

Fixed series order and colours, labelled axes, no colour-only legends, a text
summary of the point the chart makes, and the charting library loaded only on the
page that uses it.

### 13.10 Images and media

Real visuals over stock. AVIF or WebP, responsive sizes, width and height set,
lazy below the fold, meaningful alt text or empty alt for decoration, captions for
video, no autoplay with sound.

### 13.11 Notifications and email

Designed with the same hierarchy as a screen. Email and generated images take
literal colour values, not CSS variables.

---

## 14. Mobile, performance and accessibility floors

### 14.1 Mobile

- Median device assumption: a low to mid-range Android on patchy 4G, unless the
  project sheet says otherwise.
- 360px first. No horizontal scroll at 320px.
- Touch targets 44 x 44 minimum (48 for stressful flows); chips at least 36px tall
  with 8px between; links at least 24px tall.
- Safe-area insets on every fixed element.
- The primary action sits in a sticky bar above the bottom navigation on phones,
  inline at the end of content on desktop.
- No `backdrop-filter`, no `will-change` sprinkled ad hoc.
- PWA: installable, shell cached; ask for push permission only after the user did
  something that makes push useful. Version icon file names (installed apps keep
  the old icon until the URL changes).

### 14.2 Performance budget

| Measure | Budget |
|---|---|
| First-load JavaScript per public route | 150 kB gzipped or less |
| LCP | 2.5s or less (75th percentile) |
| INP | 200ms or less |
| CLS | 0.1 or less |

Heavy libraries (charts, confetti, editors) load dynamically on the one page that
needs them. Hoist static style objects out of render. Avoid layout that depends on
web fonts arriving; size fallbacks to match.

### 14.3 Accessibility (WCAG 2.2 AA)

- Contrast per section 9.5. Never colour alone.
- Every function works by keyboard. Visible focus on everything interactive; never
  remove an outline without a replacement.
- One H1 per page, then H2 and H3 in order. Landmarks and a skip link.
- Visible labels on every field; errors announced.
- `aria-live` on status text that changes without navigation.
- Text resizes to 200% without breaking; reflow at 320px.
- `lang` set on the page and on any passage in another script.
- Reduced motion honoured globally.
- Spot-check with a screen reader before launch.

### 14.4 SEO and redesign safety

Unique title and description per route; one H1; sitemap and robots; structured data
(Organization, FAQPage, and so on); readable URLs; 301 redirects for every changed
URL, one hop, kept permanently; baseline Search Console and Web Vitals before a
domain or URL move.

---

## 15. Trust, safety and privacy

### 15.1 For free services and sensitive subjects

- State, on every share surface and in the footer, what the service will never do
  (ask for money, ask for an OTP). Show no amounts, payment IDs or QR codes on brand
  surfaces.
- Show who runs it (a real name), how it is funded, how to report misuse.
- No fake urgency, no countdowns, no dark patterns.
- Real proof only. Do not imply activity that does not exist.

### 15.2 Sensitive data

- Collect the minimum; explain why at the field; offer export and delete.
- Public views show area-level data only, never exact locations or phone numbers.
- Reveal contact details only after mutual consent, from a query that cannot select
  them for anyone else.
- Name every third-party service in the privacy notice before it is used. Send it
  the least data needed (round coordinates), only on the user's action, and store
  nothing you do not need.

### 15.3 People under stress

One decision per screen, plain verbs, large text and targets, one-handed use, what
happens next and how long it takes, a next step on every failure, a calm tone.
Design dark or dimmed themes for products used at night and test at minimum
brightness.

### 15.4 Health and safety facts

The interface never lets a user self-certify past a safety floor (clinical,
financial, legal). Ask for the fact (when did you last donate) and derive the rule
on the server; show the result before confirming; refuse rather than silently
clamp. Do not show rules the product does not implement.

---

## 16. Brand and logo

The full process for designing a mark is in [LOGO_BIBLE.md](LOGO_BIBLE.md). This
section is the short version a screen designer needs.

### 16.1 The mark

- Strategy before sketches. Start from the relationship or the user's moment, not
  from the product's objects or places.
- One idea, describable in one sentence, with a rationale for why it belongs to
  this brand and no other.
- Works in black and white first, as a solid silhouette, at 16px and at billboard
  size, in dark mode.
- A responsive system: primary lockup, icon, favicon, one-colour versions, clear
  space as a ratio, minimum sizes. One standard wordmark in the product chrome; a
  special variant appears only where it is approved and tested at 390px.
- Generated from one geometry source by a script. Output files are never hand-edited.

### 16.2 Originality

- Screen for clichés (lightbulb, globe, swoosh, roof, leaf, shield, speech bubble,
  dot grids, gradient app squares) and for first-glance misreadings (a phone, a
  train, a plug, a UI icon).
- Screen for protected or loaded symbols: humanitarian emblems (the red cross and
  crescent are protected by law), government and health-authority seals, religious
  shapes (pointed arches), political party symbols in the market.
- Reverse-image search and the trademark registry for every market before launch.
  AI output gets the same checks.

### 16.3 Brand in the interface

The brand colour is the mark and the primary action. The brand lives in one
signature element used in the product (a diagram, a line, a motion), not in colour
flooding the chrome.

### 16.4 Imagery

No gore, needles, hospital beds or distressed faces for medical subjects. Show
people, hands, places, the act of helping. No stock handshakes.

---

## 17. Process, verification and governance

### 17.1 The process

1. Discovery (section 3), recorded in the project sheet.
2. Audit (redesign) or inventory (new build).
3. Information architecture and flows; greyscale wireframes with real copy, mobile
   first.
4. Owner approval of the structure.
5. Visual direction: two or three options, each with what changes, who gains and
   the cost; one recommended.
6. Tokens and primitives; gallery.
7. Build pages from primitives.
8. Verify (17.3) and run checks (17.4).
9. Owner review on a real phone.
10. Generalise every finding (17.5), then ship and measure.

### 17.2 Presenting options

Show a recommendation, not a survey. Say plainly what an option does not change
(for example "this keeps the old signed-in layouts"). Name any conflict with a
recorded decision out loud, and propose anyway when the owner asked for a rethink.

### 17.3 Verification: see it rendered

- A screen is not done until it has been seen rendered, signed out and signed in,
  at 360 (or 390) and 1440, in light and dark.
- Verify against a production build, not a development server: dev servers can
  serve unstyled pages or exhaust memory, and their output is not what ships.
- Capture screenshots in short batches; keep long runs in the background.
- Measure, do not guess: overflow per page, sizes under the floor, controls under
  44px, contrast of edges.

### 17.4 Enforce with checks

Write each machine-checkable rule as a script that runs in pre-commit or CI:

| Check | Fails on |
|---|---|
| Tokens | Raw colours in components (ratchet per file); mirrors drifting; deleted token sets returning; surface equal to ground; field edge under 3:1 in either theme |
| Copy | A heading that is a question, ends in a full stop, is not sentence case, or exceeds 6 words (8 for a page title); the same for sheet, callout and empty-state titles; a row title with a full stop or a "Label: thing" prefix |
| Types | Any type error |
| Layout | Horizontal overflow at 360 and 1440 on every route |
| Navigation | Any old URL that does not resolve |
| Banned characters | Whatever the project bans (for example em dashes in authored text) |

Allow justified exceptions with an inline marker and a reason of 20 characters or
more, so every exception is greppable and explained. Checks read literal strings;
data-driven text (user questions, place names) is out of scope by design.

What no check covers, the reviewer covers: hierarchy (squint test), the number of
sizes and big elements per screen, repetition, and whether the copy makes sense to
a new user.

### 17.5 Generalise every review finding

When a reviewer flags one screen, ask: what rule did this break, where else does it
break, and what will stop it next time? Then:
1. fix it on every page, not just the one named;
2. fix the cause in tokens or primitives if it lives there;
3. write the rule into the design system;
4. add a check if a machine can see it.

A fix without a rule comes back on the next screen.

---

## 18. The lessons ledger: mistakes that became rules

Each line is a real failure from shipped work, the rule it produced, and where that
rule lives in this guide.

| What happened | Why it was wrong | Rule | Section |
|---|---|---|---|
| A "redesign" shipped new logo, fonts and colours on the old signed-in structure | The owner wanted pages, flows and navigation rethought; structure had been deferred without saying so | Structure before style; never defer structure silently | 2 (law 3), 17.2 |
| Contrast ratios were checked and declared "hierarchy" | Ratios do not decide what the eye reaches first | Hierarchy is order of attention; squint test | 6.3 |
| Cards were the same colour as the page, edges at 1.3:1 | Users could not tell what to click or what was grouped | Cards lift; tappable edges 3:1+ (aim 4:1) | 9.5, 12 |
| Secondary buttons were grey text in a faint box; ghost buttons grey text | Read as disabled or as plain text | Secondary is full ink with an edge; text actions are accent words | 12 |
| Status was drawn as pills | Pills look like buttons; users tapped status | Shape means tappable; status is icon and word, no shape | 5.9, 12 |
| Headings like "Can you give today?", "Asking you", "Worth knowing" | Questions and narration make users read to find out what a section is | Headings are noun labels, 6 words max | 7.1 |
| Every request row was a sentence ("Donors are being asked.") with the hospital in grey | The subject was quieter than the narration | Row title is the subject; status is a tag | 5.7, 7.2 |
| A status tag component existed and was used in 2 files | Nothing required its use | Built is not used: count usage, enforce with checks | 8.4 |
| Each review fixed only the screens named | The same fault appeared on the next screen | Generalise every finding site-wide, into the system | 17.5 |
| A design playbook was read once and never turned into checks | Its rules were known and not applied | Rules become checks | 2 (law 12), 17.4 |
| "Research" was five search snippets | Shallow, and missed what the project already knew | Read primary sources; check existing docs first | 3.4 |
| The brand red was in the header, footer, links and errors | Red meant everything, including danger | Accent for action only; neutral chrome; errors in another hue | 9.2, 9.3 |
| Error text was coloured red in many places | Confusable with the brand, and colour-only | Errors are a tinted panel, edge, icon, ink text | 5.12, 9.1 |
| Urgency used colour | Colour-blind users and greyscale lose it; it borrowed the brand | Urgency by icon shape, weight and word | 5.9, 9.1 |
| About 70 emoji used as icons in chrome and headings | Inconsistent across platforms, read aloud by screen readers, looked assembled | One icon library | 11.6 |
| Title Case and system words ("Danger Zone", "Broadcast Status") | Reads as an internal tool | Sentence case, user words | 7.1 |
| Exclamation marks on an emergency confirmation | Celebration is wrong under stress | Calm tone; no exclamation marks in chrome | 7.6 |
| Two equal primary actions in the hero | Splits attention; neither wins | One primary per screen; second door is secondary | 4.4, 5.4 |
| A diagram of the machinery filled half the first screen | Explained how before the visitor cared | Tool first; explanation below | 2 (law 2), 5.4 |
| A proposed live activity counter would show near-zero numbers | A zeroed scoreboard is an anti-proof | Real proof only; no counters that show emptiness | 5.5 |
| The app heading repeated the tab label | Wasted the most valuable line | No repetition; use the person's name or nothing | 5.6, 5.10 |
| Settings were a value grid plus a separate "Change" button | Two places to look, one action hidden | Settings are rows that open their editor | 5.10 |
| Pause and resume lived on Home while the bar already showed status | Same state in two places | One control, owned by the status chip | 4.3, 5.6 |
| Contact folded into About | The tool was hidden behind a story | Tool first: contact is its own page, form at the top | 5.19 |
| An area search by name only knew post office names | A clever input that failed the real task | Use the primitive people know (postal code) plus "use my location" | 4.5 |
| Helper text at 12 to 13px across pages | Unreadable on low-end phones | 14px floor for any text | 10.2 |
| A special logo lockup clipped at 390px in the bar | Untested at the smallest width | Standard wordmark in chrome; test at 390 | 5.1, 16.1 |
| A special logo variant was misread twice before building | The brief was ambiguous and not confirmed | Confirm the reading of a visual brief before building | 17.2 |
| Logo rounds built around places and buildings, then dot grids | Common territories, read as other brands | Start from the relationship; screen clichés and misreadings | 16.2 |
| Turmeric yellow proposed as a second brand colour | Red plus yellow reads as a sale or wedding card; yellow means caution | Check colour pairs against culture and semantics | 9.8 |
| A UI line promised critical alerts bypass the weekly cap | The code had no such exemption | Never write a promise the code does not keep | 7.6 |
| Visual checks run on a dev server served unstyled pages and ran out of memory | Not what ships; it killed the session | Verify on a production build, short batches | 17.3 |
| Lowered opacity used for disabled and pressed states | Reads as a slow repaint or as broken | Disabled colour; press by scale and background | 5.13, 12 |
| A donor could type their own rest interval | Lets a user self-certify past a clinical floor | Ask the fact, derive the rule on the server | 15.4 |

---

## 19. Checklists

### 19.1 Before design

- [ ] One-sentence job for the site and for every page
- [ ] Project sheet filled (section 20)
- [ ] Which side the default page serves; where the second door is
- [ ] Existing docs, decisions and rejected ideas read
- [ ] Redesign: route inventory, measured audit, what stays as an idea, URL map

### 19.2 Before build

- [ ] Wireframes in greyscale with real copy, mobile first, approved
- [ ] Every page's sections checked against section 5 (include and exclude)
- [ ] Tokens and primitives exist for everything the pages need
- [ ] Status vocabularies defined in code
- [ ] All states listed per screen

### 19.3 Before ship

- [ ] Seen rendered: signed out and in, 360 and 1440, light and dark, on a production build
- [ ] Squint test and five-second test on each new screen
- [ ] At most three sizes and two big elements per screen; subject largest and darkest
- [ ] No heading that is a question or sentence; no row title that is a sentence
- [ ] Everything tappable has shape; nothing else does
- [ ] No text under 14px, no control under 44px, no link under 24px tall
- [ ] Contrast: text 4.5:1, tappable edges 3:1+, surface differs from ground, both themes
- [ ] No colour-only meaning; no emoji icons; no raw colour values
- [ ] Loading, empty and error states present on every route
- [ ] Keyboard, focus, skip link, labels, `aria-live`, reduced motion
- [ ] Performance budget and Web Vitals measured
- [ ] Redirects resolve; metadata, sitemap, robots, structured data present
- [ ] Every third-party service named in the privacy notice
- [ ] All checks in section 17.4 pass
- [ ] Every review finding generalised and written into the system

---

## 20. The project sheet: fill this in per project

Copy this table into the project's design system file. Every Default in this guide
resolves to a value here. An agent that finds this sheet empty fills it with the
owner before designing.

| Item | Value |
|---|---|
| Site job, one sentence | |
| Primary user, their device, network and state of mind | |
| Sides of the product; which the default page serves | |
| Primary action; secondary action | |
| Brand adjectives (feel / never feel) | |
| Accent colour and its only roles | |
| Success, error, not-yet and urgency treatments | |
| Ground, surface, ink steps (light and dark) | |
| Type family, weights, scripts | |
| Type scale values | |
| Page widths | |
| Radius, elevation and motion values (if not the Defaults) | |
| Icon library | |
| Status vocabularies per object (six words max each) | |
| Public navigation items | |
| App tabs | |
| Trust line ("We never ...") | |
| Banned characters or words | |
| Device and performance budget | |
| Markets for privacy law and trademark checks | |
| Recorded exceptions to this guide, each with its reason | |

---

## 21. Sources

Research, read directly:
- Nielsen Norman Group: F-shaped reading, visual hierarchy, cards versus lists,
  indicators, Jakob's law, eye-tracking patterns.
- GOV.UK Design System and service manual: writing guidelines, Tag, summary list,
  headings.
- NHS digital service manual: Tag, content style, reading age.
- Android developer guidelines: settings, list subtext.
- IBM Carbon: status indicators, empty states.
- Atlassian design system: sentence case, voice.
- W3C WCAG 2.2 AA: contrast, target size, reflow, focus.
- Google: Core Web Vitals thresholds; research on visual complexity and
  prototypicality.
- Lindgaard et al.: first impressions in about 50ms.
- Logo practice: Paul Rand; FedEx, Nike and WWF case histories; trademark registries
  (IP India, USPTO, WIPO, EUIPO).

Practice, earned: a design system built with tokens, primitives, a gallery and
enforcing checks, and three rounds of owner screen review on a real phone whose
findings are the lessons ledger in section 18.
