@AGENTS.md

# 123or4: the venture library

123or4 is being rebuilt from a Phoenix restaurant platform into a venture library where proven Executive MBAs, PhDs, Ground holders and investors find each other through projects. The full brief is `build-scope.md`. Read it before any work.

## Where the build stands

- Branch: `venture-library`. `main` keeps the old restaurant site; do not merge into it until Wil asks.
- Current checkpoint: **1. Foundation** (in progress: code built; waiting on the Supabase project being restored, the migration applying, the school list for the seed, the repository going private and the Vercel preview link).
- Completed checkpoints: none.

When a checkpoint passes its "Done when" test, tick it in `build-scope.md`, update the two lines above, and stop for Wil to review the preview link before starting the next one.

## How to work

1. Work one checkpoint per session, in order. Do not build anything listed under "Later" in the brief.
2. Before writing Next.js code, read the relevant guide in `node_modules/next/dist/docs/`, as AGENTS.md requires.
3. Run `npm run lint` and `npm run build` before every commit. Do not push a build that fails.
4. Commit in small steps with plain messages that say what changed for the user.
5. When a screen is described by a reference site in the brief's Pages table, follow that site's structure rather than inventing a layout.

## Rules that never bend

- The old restaurant tables stay untouched. New migrations add tables; they never alter or drop old ones.
- Verified badges and typed interest are separate and never merged into one score. Enforce this in the schema and row-level security, not only in the interface.
- No checkpoint can be confirmed by the project owner alone.
- At runtime the AI writes content into fields and never writes code or layout. A fixed set of components renders everything.
- The AI never invents a fact. Profile drafts carry a source for every claim, and the project interview may not add a number or a name the owner did not give. Every AI addition stays marked until a person approves it.
- Text is stored once, in its author's language. Translations go in the `translations` table, and an owner's correction is never overwritten.
- No secrets in the repository. Keys come from environment variables; `.env.example` lists names only.
- Design: clean, never small. Respect the type floor (body 17 px, card pitch line 24 px, headlines 48 to 72 px). No tracked-out capitals, tiny gray labels or hairline-rule minimalism. The four lane colors are the only saturated colors.

## The presentable baseline

Nothing is shown to Wil or committed as a screen unless it would sit comfortably beside the references: Jasper, Upwork and Intercom first, then South Park Commons, Mobbin, MUBI, Letterboxd, Linear and Stripe. Where the brief does not specify a detail, reach for that end of the spectrum, never the default, the template or the first idea. If a choice would look at home in a hackathon demo, a school project or a UI kit, it is wrong.

- **Color is an accent, never a fill.** Neutrals carry every page. Lane colors appear only where they mean something: a badge slot, a needs marker, a small indicator. Never as a card background, a large block or the four colors set side by side as tiles. Lane colors are muted and deep (brick, ochre, forest, violet), not primary.
- **Hierarchy comes from type and space.** One family. Display headlines are set large, at regular or medium weight (400 to 500, as Jasper, Intercom and Upwork do), never bold, with tight tracking around -0.04em and line height near 1.0. Body text is set loose, and line length stays near 60 to 70 characters. Han text drops the negative tracking and is measured in em.
- **Heroes are composed, not stacked.** Center the headline and its supporting line, as Jasper and Intercom do. Buttons are crisp and square-cornered: one dark solid, one outlined. Separate sections with generous space, not boxes, borders or shadows.
- **Restraint in surfaces.** No bubbly rounded cards with drop shadows by default, no gray boxes around empty states, no pills where plain text will do. A surface earns its edge by holding something.
- **Real content or none.** No placeholder marketing copy, no emoji, no clip art, no stock imagery. If the words are not decided, show less.
- **Check before showing.** Screenshot every changed screen at desktop and phone width and compare it against a reference before calling it done.

## Archive

The restaurant-platform brief is `docs/archive/restaurant-build-scope.md`. It explains why the old code is shaped the way it is; it does not describe what to build now.
