# 123or4 — Site Build Scope

Dec 3, 2026 · Wil Ko

This file is the build brief for the venture library. The editable version lives in Claude Docs: https://claude.ai/artifact/Qxcz3mVWxbvae8EsdY7PEE. When the two disagree, update this file to match the doc. The previous restaurant-platform brief is archived at `docs/archive/restaurant-build-scope.md`.

## Purpose

123or4 is a venture library where proven Executive MBAs, PhDs, holders of verified ground and verified investors find each other through projects. The project is the unit of the site, not the person. Every visitor meets one question: does this venture need a 1, a 2, a 3 or a 4?

The beta must prove three things. Members will post real projects. Peers will signal typed interest in them. And the matching will put the right people in front of the right project.

The beta is built in two weeks on the old 123or4 accounts, with a completely new design.

## Structure

The four numbers are both the lanes a project can need and the badges a member can hold. One meaning per number, everywhere on the site.

| Number | Lane | Who holds it | Verified by |
| --- | --- | --- | --- |
| 1 | Executive | Executive MBA students and graduates with a record of rising leadership | Invitation from a member of the same program; degree records later |
| 2 | PhD | Doctoral candidates, postdocs and faculty from approved colleges | Invitation from a sponsor in that college |
| 3 | Ground | Members with access to a factory, lab, hospital or regulatory path | Manual review at launch |
| 4 | Capital | Verified investors | Manual review at launch |

**The gate.** Proven is the gate word. Admission takes a university email and an invitation code from a member. Each code carries its sponsor's school or college, is single-use and expires. You review the first hundred admissions by hand.

**Badges are earned, never requested.** Each profile shows a square with four slots. A verified badge fills its slot in its lane color, and a member can hold several.

**Everyone posts.** Executives and PhDs post projects. Ground holders and investors post offers, such as an open tooling line or a check size in a sector, and offers get a card and a trailer like any project.

**A venture library, not a people directory.** People are reached through the credits of projects, never by browsing names.

## Experience

The site borrows the visual language of a streaming service: a library that feels large without overwhelming a careful professional reader. The look is clean, in the manner of South Park Commons and Mobbin, and interaction carries the flourish instead of color and type.

**Navigation.** A category bar of venture types runs across the top, as on Kickstarter, so a first visit reads as a library of ventures. A category appears only once it holds enough projects to fill a row.

**Rows.** One featured project sits at the top, then a few rows per screen, each built around one idea. Rows run off the screen's edge with the next card cut in half. Row names are decided later. While the library is small, show fewer rows and place each project in no more than two of them.

**Cards.** Every card shows the pitch line in the form "X meets Y," the needs badges, and a 30-second text trailer underneath. If the pitch line does not attract, the owner reworks it. For research that resists the convention, the AI proposes a line and the owner edits it.

**Typed interest.** Members respond with "I would join," "I would fund," "I could open ground" or "I want to follow this," never a like. Each response has its own motion.

**The move into depth.** Clicking a card travels into the project. Each step deeper passes a checkpoint, and the deeper a project has gone, the more the team has earned.

1. **Posted.** The card and trailer. The surface, not a checkpoint.
2. **Signal.** Enough typed interest from verified members, recorded by the platform.
3. **Cast.** The roles the owner declared are filled and accepted.
4. **Working.** A first real deliverable, confirmed by a teammate other than the owner.
5. **Proof.** Outside evidence such as incorporation, a pilot customer, a funding round, a patent filing or a grant.

Past Proof, the project graduates to a shelf of its own and is considered in the wild.

**Checkpoints are markers, not gates.** They can be reached out of order, a pivot can reopen Cast without penalty, and thresholds can vary by sector. No checkpoint is confirmed by the owner alone.

**Seasons and episodes.** Checkpoints work like seasons and updates like episodes. Episodes come in four types: Progress, Challenge, Pivot and Ask. A Challenge can open a temporary role on the spot, turning a setback into a call for help.

**Cast and crew.** A project's credits list filled roles and uncast roles. An uncast role is the one element allowed a quiet repeating motion. A member's page is a filmography of the projects they were cast in, their role and how deep each one went.

**Presentation is earned by depth.** Posted and Signal projects show a uniform card. Cast opens the project page with credits, episodes and the owner's artifacts. Working adds custom key art and a project site rendered from the record. Proof unlocks the full showcase and eligibility for the featured slot, which rotates between graduates and rising projects. Evidence such as a prototype can be attached at any stage; only the frame waits for depth.

## Pages

Every beta screen inherits its structure from a site that already solved it, so no flow is wireframed from scratch except the move into depth.

| Screen | What it holds | Inherits from |
| --- | --- | --- |
| Front page | Animated wordmark, headline, gate line, request an invitation (set word for word under Front page) | South Park Commons |
| Sign-up | University email magic link, invitation code, consent | South Park Commons |
| Onboarding | Paste one anchor link, review the AI-drafted profile, claim badges as pending | Mobbin onboarding patterns |
| Home | Category bar, featured project, rows of cards | Kickstarter bar, MUBI home |
| Project page | Pitch, trailer, credits, episodes, typed interest, artifacts | Kickstarter tabs, MUBI layout, Wellfound fields |
| The move into depth | Checkpoints passed, cast, uncast roles, suggested cast | Original to 123or4 |
| Project interview | Chat that drafts the project's fields and pushes back on weak claims | Original to 123or4 |
| Member page | Badge square, approved profile, filmography | Letterboxd profile |
| Matches | Suggested projects or people, each with a one-line reason; accept or decline | Letterboxd activity, streaming recommendation rows |
| Admin | Invitation review, badge verification, sponsors by school, moderation | Old 123or4 admin portal |

The project site rendered from the record, unlocked at Working, is a later page. The beta reserves the route for it.

**Front page.** The front page holds three elements above the invitation form. Set the copy word for word; do not rewrite it or add to it.

- **Wordmark.** 123or4.com sits top left. On load, the 1 enters from the left, the 2 drops in from the top, the 3 rises from the bottom and the 4 slides in from the right. "or" and ".com" are static. It runs on load and again whenever the reader scrolls back to the top. Simple and elegant is the bar. With reduced motion set, the wordmark appears in place.
- **Headline.** Where proven people find ventures, experts, funding, one another. Set on two lines, breaking after "people". The last word is a reel that rolls upward on a set rhythm: 1.8 seconds on each word, then one another, where a period appears after a beat to close the loop; after another beat the reel returns to ventures, without the period. It never stops; a pause control sits beneath it, and with reduced motion set it rests on one another.
- **Gate line.** Executive MBA students and alumni, PhDs, and those with terminal degrees in their field. Set at full weight directly under the headline, on one line on desktop. Beneath it, "By invitation only." sits in white on a solid black block.

Below them sits the request-an-invitation form. No explanatory paragraph, no lane descriptions and no product summary appear on the page.

## Data model

All tables live in Supabase. Text is stored once, in the language its author wrote it in, and translations live in their own table so any number of languages can be added without changing the schema.

| Table | Key fields | Notes |
| --- | --- | --- |
| schools | name, type (EMBA program or ASU college), allowed email domains | Approved list only |
| sponsors | member, school, invitations remaining | Root sponsors issue the first codes |
| members | name, school, profile text, source language, reading language, anchor link, consent record, founding member flag | Profile is AI-drafted and member-approved |
| badges | member, lane (1 to 4), status (pending, verified), verified by, verified on | Earned, never self-granted |
| invitations | code, sender, school, used by, expires on | Single-use; the sender link is permanent |
| projects | owner, kind (project or offer), category, pitch line, trailer, needs (any of 1 to 4), fields from the interview, AI-added terms flagged | Text translated on first view |
| roles | project, lane, title, status (open, cast), member | Open roles are the uncast credits |
| interest | project, member, type (join, fund, ground, follow), created on | Typed interest feeds Signal and matching |
| checkpoints | project, checkpoint (Signal, Cast, Working, Proof), reached on, confirmed by, evidence link | Never confirmed by the owner alone |
| episodes | project, type (Progress, Challenge, Pivot, Ask), body, opened role | A Challenge can open a role |
| matches | project, member, reason, status (suggested, accepted, declined) | Every suggestion carries a one-line reason |
| artifacts | project, kind (prototype, deck, video, paper, patent), link or file | Attachable at any stage |

**Languages.** Every member chooses a reading language in their settings, and visitors can choose one from the header. A `translations` table holds one row per record, field and language, with the source text's version, so a translation is redone only when the original changes. Translations are produced the first time someone reading that language opens the record, then cached. Owners can correct the translation of their own pitch line in any language, and a corrected version is never overwritten by the machine. Interface text lives in message files, one per language, so adding a language means adding a file.

## AI services

One model service handles four jobs. In every job the AI suggests and structures, the member approves, and the AI never invents a fact.

- **Profile drafting.** From one anchor link the member supplies, the model drafts a professional profile with a source beside each claim and suggests which lanes the record supports. The member edits and publishes. The site does not scrape LinkedIn; members paste or connect their own profile.
- **Project interview and translation.** A chat interviews the owner the way a serious partner would: the problem, who pays, what is proven, what is needed. It drafts the project's fields, adds industry terms where the owner left them out, proposes a pitch line when the idea resists the convention, and pushes back on weak claims. Every AI-added term or sentence is marked until the owner approves it.
- **Matching.** Embeddings plus rules connect open roles and offers with members. Typed interest, badges and lane fit carry the weight. Each suggestion comes with a one-line reason, delivered on the site and in a weekly digest.
- **Translation into each member's chosen language,** labeled as machine-translated.

**Rendering rule.** The model writes content into fields and never writes code. A fixed set of components renders every card, page and later every project site, in one house style. The system, not the member, chooses among two or three layouts by project kind: research, product, or service and platform.

## Design system

The look is clean in the manner of South Park Commons and Mobbin. Color and type stay calm, and interaction carries the personality. Clean never means small.

| Element | Choice | Notes |
| --- | --- | --- |
| Base | Light, neutral background with near-black text | Matches the South Park Commons and Mobbin reference |
| Depth mode | The screen dims toward dark as a member moves into a project | A theater effect: the library is lit, the project is the stage. Open decision |
| Latin type | Geist Sans, loaded through Next.js | Free, made by Vercel, fits the stack |
| Other scripts | The Noto Sans family, loaded only for the languages a reader selects | Covers Chinese, Korean, Japanese, Arabic and most other scripts, matched to the Latin weights |
| Type floor | Body 17 px, card pitch line 24 px, page headlines 48 to 72 px | No tracked-out capitals, no tiny gray labels |
| Lane colors | 1 Executive red, 2 PhD yellow, 3 Ground green, 4 Capital violet | The only saturated colors on the site. Red and yellow follow your first badge sketch; green and violet are proposals |
| Badge square | Four slots in a 2 by 2 grid, outlined when pending, filled when verified | Same size and position on every profile and credit |
| Cards | Poster proportion, 2 by 3, typographic key art from the pitch line | Uniform size in every row |
| Rows | Five to six cards visible, the next cut in half at the edge, two or three rows per screen | One idea per row |
| Motion | Card lift with trailer reveal; continuous travel into depth; badge fill; a distinct response per interest type; a slow pulse on uncast roles only | Motion is reserved for moments that mean something |
| Depth marker | A vertical marker on the screen's edge showing the checkpoints passed | Borrowed from Time Machine's timeline |
| Imagery | No stock photography. Members' own artifacts, prototypes and lab images only | Generated key art until a project supplies its own |
| Language toggle | A language menu with every supported language, chosen by each member and remembered | Replaces the old two-way toggle; the launch list grows by adding message files |

## Services, keys and domain

Every service below is either already in your accounts from the old build or free to start. You hold every key; the code reads them from environment variables and never stores them.

| Service | What it does here | Status |
| --- | --- | --- |
| GitHub | Code repository, mrkobot/123or4 | Existing; make private |
| Vercel | Hosting, preview links for every push, nightly scheduled jobs, the domain | Existing |
| Supabase | Database, magic-link sign-in, row-level security, file storage for photos and artifacts, pgvector for matching | Existing project; new tables added beside the old ones |
| Anthropic API | Translation (Claude Haiku, as now), profile drafting, the project interview and match reasons | Existing key |
| Voyage AI | Embeddings for matching; Anthropic does not offer its own embeddings and recommends Voyage | New account, free tier to start. Open decision |
| Resend | Sending magic links and the weekly digest; Supabase's built-in email is rate-limited and meant for testing | New account, free tier to start |
| ORCID public API | Reading a scholar's public record from their ORCID ID | Free, no key needed |
| OpenCC (opencc-js) | Converting between Traditional and Simplified Chinese without an AI call | Free library |
| Namecheap | Registrar and DNS for 123or4.com | Existing |
| Stripe | Payments | Keys exist; unused until a paid tier |

**Environment variables**

- Already set: `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`, `ANTHROPIC_API_KEY`.
- To add: `VOYAGE_API_KEY`, `RESEND_API_KEY`, `CRON_SECRET` (protects the nightly matching job).
- To remove: `NEXT_PUBLIC_GOOGLE_CLIENT_ID`, since Google sign-in goes away.

**Connecting the domain, after checkpoint 10**

1. In Vercel, open the project's Domains settings and add `123or4.com` and `www.123or4.com`.
2. Vercel shows the DNS records it needs. Paste them into Namecheap under Advanced DNS, replacing whatever the old site uses.
3. In Resend, add the domain and paste its verification records into Namecheap as well, so magic links and digests arrive from 123or4.com and stay out of spam folders.
4. In Supabase, set the site URL to `https://123or4.com` and add it, with the Vercel preview pattern, to the allowed redirect addresses for sign-in.
5. Send yourself an invitation on the live domain and sign in end to end.

Steps 3 and 4 can be done at checkpoint 2 on a subdomain such as `beta.123or4.com`, so sign-in works on the preview long before launch.

## Beta scope versus later

The beta ships everything a member needs to get in, post, signal and be matched. Everything that depends on volume or outside data waits.

| In the two-week beta | Later |
| --- | --- |
| Gate: university email plus invitation code, sponsors by school, manual review queue | Automated verification through ORCID, dissertation records and the National Student Clearinghouse |
| AI-drafted profiles with the badge square, badges verified by hand | Opt-in CIRA signal on profiles |
| Projects and offers with pitch line, trailer and needs | Project sites rendered from the record, unlocked at Working |
| Project interview and translation layer | Mockup guidance and a hands-on service for flagship projects |
| Category bar, featured project and rows | Named rows beyond the basics, once the library is large enough |
| Typed interest | Milestone reviews between teammates |
| Checkpoints with confirmation rules | External confirmation of Proof against public records |
| Episodes of four types | Project rooms with commitments and follow-through tracking |
| Credits, uncast roles and member filmographies | Repeat-collaboration signals feeding the matching |
| Matching with reasons and a weekly digest | Integrations with ORCID, Google Scholar, Crunchbase and calendars |
| Member-selected language, with translations cached per language | Faculty office hours and student-approved endorsements |
| Consent at sign-up, private by default | Recruiter and investor access through opt-in signals |
| Move into depth, built on top of working plain pages | Kit for onboarding new schools |

## Migrating 123or4

The plumbing carries over and everything a visitor sees is new. The old build lives in the GitHub repository [mrkobot/123or4](https://github.com/mrkobot/123or4), last updated August 8, 2026: a Next.js 16 app on React 19 and Tailwind 4, with Supabase for data and authentication and Claude Haiku for translation. Content does not migrate: restaurant reviews and classifieds have no place in a venture library, and community accounts cannot move into a gated network without fresh consent. The repository is public, so make it private before new work lands in it.

| Part of the old build | Where it lives | Decision |
| --- | --- | --- |
| Supabase clients for browser, server and admin, plus session middleware | src/utils/supabase, src/middleware.ts | Keep as is |
| Bilingual layer: language provider, toggle, every UI string in both languages | src/components/LanguageProvider.tsx, LanguageToggle.tsx, src/utils/language.ts | Keep the provider; replace the two-column storage with the translations table and message files |
| Machine translation through Claude Haiku, with a preview route | src/utils/translate.ts, src/app/api/translate-preview | Keep; extend into the project interview and the translation layer |
| Email-domain trigger that assigns a role at sign-up (now: whatiflove.org becomes staff) | supabase/migrations, staff_domain_autopromote | Keep, re-purposed as the school-domain check for the gate |
| Role check that guards staff pages, backed by row-level security | src/utils/staff.ts | Keep; staff becomes admin for invitations and badge verification |
| Staff portal: work queue, verify and archive, flag moderation, editor management, CSV import | src/app/staff | Keep the shell and moderation; rebuild the queues for invitations and badges |
| Editor score kept separate from community score | src/utils/ratings.ts, ScoreBadges.tsx | Keep the principle; rebuild as verified badges kept separate from typed interest |
| Photo dropzone and carousel | PhotoDropzone.tsx, PhotoCarousel.tsx | Keep for artifacts and key art |
| Authentication: Google sign-in and email with password | src/app/login, GoogleSignInButton.tsx | Replace password sign-in with magic links tied to invitation codes |
| Rating widget and voting animation | RatingWidget.tsx | Retire; the numbers survive as lanes, not grades |
| Coral, Airbnb-style card design | globals.css, ListingsBrowser.tsx | Retire |
| Tables for cities, restaurants, reviews, listings, ratings, editors and client requests | supabase/migrations | Retire; replaced by the new data model |
| Restaurant reviews and community accounts | Live Supabase project | Archive; do not import |
| Stripe keys in the environment template | .env.example | Leave unused until a paid tier exists |

**Migration steps**

1. Export the old database and store the archive.
2. Add the new tables to the existing Supabase project beside the old ones, never altering or dropping an old table.
3. Build on the venture-library branch of the existing repository, where the modules marked Keep already live.
4. Build the new tables from the data model above.
5. Deploy to a preview address on Vercel, then point the domain at it when the beta is ready.

## Build checkpoints

The beta is built through ten checkpoints in order, about two weeks in all. Each one ends with something you can click through on the preview link, and the next does not start until it passes.

- [ ] **1. Foundation.** Repository private, a new branch, the new tables migrated next to the old ones, and the app running on a preview link.
  Done when the preview loads and the old restaurant data is untouched.
- [ ] **2. The gate.** Magic-link sign-in, the school-email check adapted from the old domain rule, invitation codes and consent.
  Done when an invited test member gets in and an uninvited one cannot.
- [ ] **3. Profiles.** One anchor link, an AI-drafted profile with sources, member approval and the badge square with pending badges.
  Done when a member publishes a profile they approved.
- [ ] **4. Admin.** Invitation review, badge verification, sponsors by school and moderation, built on the old staff portal.
  Done when you verify a badge and its slot fills.
- [ ] **5. Projects and offers.** Posting with category, pitch line, trailer, needs and open roles. Executives and PhDs post projects; Ground and Capital, drawn from EMBA peers for now, post offers.
  Done when a member posts a project with two open roles and another posts an offer.
- [ ] **6. Project interview.** The chat that drafts a project's fields, adds industry terms, proposes a pitch line and pushes back on weak claims, with every AI addition marked.
  Done when a rough idea becomes a complete card and every AI addition is visible.
- [ ] **7. The library.** Category bar, featured project, rows, cards and typed interest.
  Done when ten seeded projects fill the rows and typed interest is recorded.
- [ ] **8. Project page.** Credits with uncast roles, checkpoints with their confirmation rules, the four kinds of episodes and member filmographies.
  Done when a seeded project reaches Signal and Cast through real actions, not database edits.
- [ ] **9. Matching.** Suggestions with one-line reasons, accept and decline, and the weekly digest.
  Done when a seeded member receives a correct suggestion and understands why from its reason.
- [ ] **10. The experience.** The move into depth layered over the working pages, the interaction details, the bilingual pass and the front page.
  Done when a new member goes from invitation to first match without help, in English and in Chinese.

The move into depth is the riskiest piece, so it comes last, over pages that already work. If it slips, the beta still functions. Pointing the domain at the new site follows checkpoint 10.

### Checkpoint 1: Foundation

**Builds**

- Make the repository private, through the GitHub API if access allows, otherwise by hand.
- Create the branch `venture-library` and move the restaurant pages (listings, posting, Best Eats) into an archive folder outside the build.
- One new migration that adds the venture tables next to the old ones: schools, sponsors, badges, invitations, categories, projects, roles, interest, checkpoints, episodes, matches, artifacts, translations and an audit log. The existing `profiles` table is extended with member fields (school, profile text, anchor link, consent, founding flag) rather than replaced, so the sign-up trigger keeps working.
- Enumerated types for lane, badge status, project kind, interest type, checkpoint and episode type.
- Row-level security on every new table: members read published profiles and member-visible projects; owners write their own projects; admins write everything.
- A seed of the approved schools and colleges with their email domains.
- The new house style as design tokens: neutral palette, the four lane colors, and a type scale with a minimum size so headlines and cards never shrink into the template look.

**Reuses:** the Supabase clients and session middleware, the language provider and toggle, and the translation utility.

**You do:** connect the Supabase project to the GitHub repository once, and confirm Vercel is connected so the branch gets a preview link.

**Done when** the preview link builds, the migration has applied, every old table keeps its row count, and an empty home page renders in every language on the launch list.

### Checkpoint 2: The gate

**Builds**

- A join page at `/join?code=…` that checks the invitation code is unused and unexpired and shows who sent it and for which school.
- Magic-link sign-in in place of passwords. Google sign-in is removed, because it would let people around the school-email check.
- The sign-up trigger rewritten from the old domain rule: it matches the email against the school's allowed domains, attaches the member to the school, marks the invitation used and keeps whatiflove.org addresses as admins.
- An exception path for EMBA graduates who no longer have a school email: an invitation from a member of the same program admits them to the manual review queue instead of refusing them.
- A consent page that records the date and version of consent, including the clause China's privacy law requires for Shanghai members.
- Middleware routing: signed-out visitors see the front page, and members who have not consented see the consent page.
- Invitation quotas: five codes per member, more for sponsors, and a limit on repeated wrong codes.

**Reuses:** the auth callback and sign-out routes, the role check, and the domain trigger as a starting point.

**Done when** these pass: an invited member with the right school email gets in; a wrong domain is refused with a clear message; a used or expired code is refused; an uninvited email cannot sign up; a graduate without a school email lands in review; a whatiflove.org account lands as admin.

### Checkpoint 3: Profiles

**Builds**

- Onboarding in three steps. First, the member supplies one anchor: an ORCID ID, which the public ORCID service returns directly, or their LinkedIn profile saved as a PDF, since LinkedIn pages cannot be read reliably by a server. Second, the AI drafts a headline, summary, career highlights, areas of expertise and suggested lanes, with a source beside each claim. Third, the member edits and approves, and only then does the profile publish.
- A reading-language setting chosen during onboarding, and translations of the approved profile produced for readers in other languages.
- The badge square component: four slots, outlined while pending, filled in the lane color once verified.
- The member page at `/m/[handle]` with an empty filmography ready for checkpoint 8.

**Reuses:** the translation utility and the photo dropzone for a portrait.

**Done when** a member uploads a LinkedIn PDF or enters an ORCID ID, receives a draft within about thirty seconds, edits it and publishes; unpublished profiles stay invisible to others; claimed badges show as pending.

### Checkpoint 4: Admin

**Builds**

- The staff portal becomes `/admin`, guarded by the existing role check.
- Four queues: new members awaiting approval (every one of the first hundred), badge verification with an evidence note and the verifier recorded, sponsors with their school and invitation quota, and flagged content.
- An audit log of every admin action.
- Notices to members when a badge is verified or declined.

**Reuses:** the staff layout, the flag moderation pattern and the work-queue screens.

**Done when** you approve a pending member and they gain access, verify a Ground badge and see its slot fill on the profile with your name recorded, and decline one and the member is told.

### Checkpoint 5: Projects and offers

**Builds**

- A posting flow at `/post` with project or offer, category, the pitch line with an "X meets Y" helper, a trailer capped at about 75 words (thirty seconds read aloud), needs from 1 to 4, and open roles with a title, lane and description.
- A flag for research that must stay unpublished until a patent filing, which hides technical detail.
- Offers, open only to members holding a verified Ground or Capital badge, with what is offered, capacity or check size, and sectors.
- The project card with typographic key art built from the pitch line and the lane colors.
- Text saved in the owner's own language and translated for each reader on first view, then cached.

**Reuses:** the posting form structure, the photo dropzone and the translation utility.

**Done when** a member posts a project with two open roles and its card renders, a member reading in another language sees it translated within seconds, a member with a Capital badge posts an offer, and a member without one cannot.

### Checkpoint 6: Project interview

**Builds**

- A chat at `/post/interview` that walks the owner through the problem, the customer and who pays, what is already proven, what is needed and why this team.
- Pushback on claims the owner has not supported, and a proposed pitch line when the idea resists the convention.
- Structured output written straight into the project's fields. Industry terms the AI adds are stored separately and highlighted, and every AI-drafted field stays marked until the owner approves it.
- A guard against invented facts: the AI may not add a number or a name that does not appear in the owner's own answers.

**Reuses:** the server-side Claude client already set up for translation.

**Done when** a rough three-sentence idea becomes a complete card in under ten minutes, every AI addition is visible until approved, and a test asking the bot to add a market figure the owner never gave is refused.

### Checkpoint 7: The library

**Builds**

- The home page: the category bar, showing only categories with at least six projects; the featured slot, chosen in admin and rotated; and rows for New this week, Needs a 1, 2, 3 or 4, Most joined, and a placeholder for "Because you're a…" until matching is live.
- Horizontal rows that cut the next card in half at the edge, with no project in more than two rows.
- Cards that lift on hover and reveal the trailer.
- Typed interest on cards and project pages: I would join, I would fund, I could open ground, I want to follow this. One of each per member per project.
- A seed script for ten real projects, entered with their owners' permission.

**Reuses:** the seed-script pattern and the browsing grid's data loading.

**Done when** ten seeded projects fill the rows with none in more than two, a category with fewer than six projects stays hidden, and typed interest is recorded and counted.

### Checkpoint 8: Project page

**Builds**

- The project page at `/p/[slug]` with tabs for the pitch, credits, episodes and artifacts.
- Credits: filled roles with each member's badges, and uncast roles with their quiet motion. A member whose lane fits can put themselves forward; the owner casts, and the person cast accepts.
- Checkpoints with their rules: Signal is reached automatically after three join or fund responses from verified members other than the owner; Cast when every declared role is accepted; Working when a teammate other than the owner confirms the deliverable; Proof when an admin confirms the evidence link. Checkpoints can be reached out of order, and a pivot reopens Cast.
- The episode composer with its four types, where a Challenge can open a new role.
- Filmographies on member pages: each project, the member's role and how deep it went.
- Presentation tied to depth: card only before Cast, the full page at Cast, and custom key art at Working.

**Reuses:** the photo carousel for artifacts.

**Done when** a seeded project reaches Signal through three real responses and Cast through real acceptances, the owner alone cannot confirm Working, and a Challenge episode opens a role that appears in the credits.

### Checkpoint 9: Matching

**Builds**

- Embeddings for projects, roles, offers and profiles, stored in Supabase with the pgvector extension. The embedding model must be multilingual, so a project written in Chinese can match a member who writes in English.
- A nightly scoring job that ranks members against open roles and offers by lane fit, verified badges, similarity and past interest, and leaves out anything a member declined.
- A one-line reason for each suggestion, written by the AI from the evidence fields only.
- A matches page with accept and decline. Accepting notifies the project owner.
- A weekly digest email every Monday, and the "Because you're a…" row filled with real suggestions.

**Reuses:** the server-side Claude client and the admin client for the nightly job.

**Done when** a seeded member receives a correct suggestion whose reason explains it, a declined suggestion does not return, and the digest arrives in a test inbox.

### Checkpoint 10: The experience

**Builds**

- The move into depth: a continuous transition from card to project to credits to uncast roles, with a depth marker on the side of the screen like Time Machine's timeline, so members always know how far in they are.
- The interaction details: the badge filling, the distinct response for each kind of interest, and the poster lift.
- The language pass over every screen: the language menu, message files for every language on the launch list, Traditional and Simplified Chinese as separate choices, and right-to-left layouts if Arabic or Hebrew is on the list.
- The front page in the manner of South Park Commons: the animated wordmark, the headline, the gate line and a request-an-invitation form that feeds the admin queue, exactly as set under Front page in Pages.
- Mobile layouts and keyboard access.

**Reuses:** the language provider, rebuilt around a language menu.

**Done when** a new member goes from invitation to first match without help, in English and in at least two other languages from the launch list, and the main pages score at least 90 for accessibility in Lighthouse.

**After checkpoint 10:** point 123or4.com at the new deployment in Vercel and update the DNS records at the registrar.

## Open decisions

- [ ] Ground and Capital come from EMBA peers for now; outside investors and ground holders are admitted later.
- [ ] Signal threshold: how many typed responses, from whom, and whether it varies by sector.
- [ ] Which ASU colleges open first. Barrett is an undergraduate honors college, so it contributes faculty or gives way to a college that trains PhDs.
- [ ] The launch list of venture categories.
- [ ] What counts as graduating past Proof.
- [ ] Whether to build in the existing repository on a new branch or start a fresh repository and copy the kept modules across.
- [ ] Which email domain the Shanghai EMBA cohort uses, and whether the other founding programs give graduates lasting school addresses.
- [ ] Whether the screen dims as members move into a project, or the whole site stays light.
- [ ] Lane colors for 3 and 4: green and violet are proposals.
- [ ] Voyage AI for embeddings, or another provider.
- [ ] Whether the old restaurant site is still live on 123or4.com, and what visitors should see until the beta launches.
- [ ] The launch list of languages, and whether right-to-left languages such as Arabic are on it.
