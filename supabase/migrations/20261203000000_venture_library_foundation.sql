-- Venture library, checkpoint 1: the foundation.
--
-- Adds the venture tables beside the old restaurant tables. Nothing here
-- alters or drops an old restaurant table. The one existing table touched
-- is `profiles`, which only gains new columns (the brief says to extend
-- it rather than replace it, so the sign-up trigger keeps working).
--
-- Two rules from the brief are enforced here, not only in the interface:
--   1. Verified badges and typed interest live in separate tables with
--      separate write paths, and there is no column anywhere that combines
--      them into one score. Members can claim a badge only as pending;
--      only an admin can verify one, and never their own.
--   2. No checkpoint is confirmed by the project owner alone.

-- ---------------------------------------------------------------------
-- Enumerated types
-- ---------------------------------------------------------------------

-- The four numbers: 1 Executive, 2 PhD, 3 Ground, 4 Capital.
create type public.lane as enum ('executive', 'phd', 'ground', 'capital');
create type public.badge_status as enum ('pending', 'verified', 'declined');
create type public.project_kind as enum ('project', 'offer');
create type public.project_status as enum ('draft', 'published', 'archived');
create type public.interest_type as enum ('join', 'fund', 'ground', 'follow');
create type public.venture_checkpoint as enum ('signal', 'cast', 'working', 'proof');
create type public.episode_type as enum ('progress', 'challenge', 'pivot', 'ask');
create type public.school_type as enum ('emba_program', 'college');
create type public.member_status as enum ('pending', 'approved', 'declined');
create type public.role_status as enum ('open', 'cast');
create type public.match_status as enum ('suggested', 'accepted', 'declined');
create type public.artifact_kind as enum ('prototype', 'deck', 'video', 'paper', 'patent');

-- Language tags such as 'en', 'zh-Hant', 'zh-Hans'. Stored as text, not
-- an enum, so a new language never needs a schema change.
create domain public.language_tag as text
  check (value ~ '^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$');

-- ---------------------------------------------------------------------
-- schools: the approved list only
-- ---------------------------------------------------------------------

create table public.schools (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  type public.school_type not null,
  allowed_domains text[] not null default '{}',
  created_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------
-- profiles: extended with member fields
-- ---------------------------------------------------------------------

alter table public.profiles
  add column handle text unique
    check (handle ~ '^[a-z0-9][a-z0-9-]{1,38}[a-z0-9]$'),
  add column display_name text,
  add column school_id uuid references public.schools(id),
  add column member_status public.member_status not null default 'pending',
  -- The AI-drafted profile: headline, summary, highlights, expertise,
  -- each claim with its source. Published only after member approval.
  add column profile jsonb not null default '{}',
  add column profile_published boolean not null default false,
  add column profile_version integer not null default 1,
  add column source_language public.language_tag,
  add column reading_language public.language_tag not null default 'en',
  add column anchor_url text,
  add column consent_version text,
  add column consented_at timestamptz,
  add column is_founding_member boolean not null default false,
  add column updated_at timestamptz;

-- ---------------------------------------------------------------------
-- Helpers used by the row-level security policies below
-- ---------------------------------------------------------------------

-- An approved member, or staff/admin.
create function public.is_member()
returns boolean as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid()
      and (member_status = 'approved' or role in ('staff', 'admin'))
  );
$$ language sql stable security definer set search_path = public;

-- ---------------------------------------------------------------------
-- sponsors
-- ---------------------------------------------------------------------

create table public.sponsors (
  id uuid primary key default gen_random_uuid(),
  member_id uuid not null references public.profiles(id) on delete cascade,
  school_id uuid not null references public.schools(id),
  invitations_remaining integer not null default 0
    check (invitations_remaining >= 0),
  is_root boolean not null default false,
  created_at timestamptz not null default now(),
  unique (member_id, school_id)
);

-- ---------------------------------------------------------------------
-- badges: earned, never self-granted
-- ---------------------------------------------------------------------

create table public.badges (
  id uuid primary key default gen_random_uuid(),
  member_id uuid not null references public.profiles(id) on delete cascade,
  lane public.lane not null,
  status public.badge_status not null default 'pending',
  verified_by uuid references public.profiles(id),
  verified_on timestamptz,
  evidence_note text,
  created_at timestamptz not null default now(),
  unique (member_id, lane),
  constraint verified_needs_verifier check (
    status <> 'verified' or (verified_by is not null and verified_on is not null)
  ),
  constraint no_self_verification check (verified_by is null or verified_by <> member_id)
);

create function public.has_verified_badge(p_member uuid, p_lanes public.lane[])
returns boolean as $$
  select exists (
    select 1 from public.badges
    where member_id = p_member
      and lane = any (p_lanes)
      and status = 'verified'
  );
$$ language sql stable security definer set search_path = public;

-- ---------------------------------------------------------------------
-- invitations: single-use; the sender link is permanent
-- ---------------------------------------------------------------------

create table public.invitations (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  sender_id uuid not null references public.profiles(id) on delete restrict,
  school_id uuid not null references public.schools(id),
  used_by uuid unique references public.profiles(id),
  used_on timestamptz,
  expires_on timestamptz not null,
  created_at timestamptz not null default now(),
  constraint used_has_date check ((used_by is null) = (used_on is null))
);

-- ---------------------------------------------------------------------
-- categories: a category shows only at six or more projects
-- ---------------------------------------------------------------------

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  visible_threshold integer not null default 6 check (visible_threshold >= 0),
  created_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------
-- projects (projects and offers share one table)
-- ---------------------------------------------------------------------

create table public.projects (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references public.profiles(id),
  kind public.project_kind not null default 'project',
  status public.project_status not null default 'draft',
  archived_reason text,
  category_id uuid references public.categories(id),
  slug text unique,
  pitch_line text,
  trailer text,
  needs public.lane[] not null default '{}',
  -- Fields drafted by the project interview.
  fields jsonb not null default '{}',
  -- Industry terms the AI added, kept apart so they stay marked until
  -- the owner approves them.
  ai_terms jsonb not null default '[]',
  source_language public.language_tag not null,
  source_version integer not null default 1,
  ip_sensitive boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint archived_needs_reason check (status <> 'archived' or archived_reason is not null)
);

create trigger projects_set_updated_at
  before update on public.projects
  for each row execute function public.set_updated_at();

create function public.can_view_project(p_project uuid)
returns boolean as $$
  select exists (
    select 1 from public.projects
    where id = p_project
      and (
        owner_id = auth.uid()
        or public.is_staff()
        or (status = 'published' and public.is_member())
      )
  );
$$ language sql stable security definer set search_path = public;

create function public.owns_project(p_project uuid)
returns boolean as $$
  select exists (
    select 1 from public.projects
    where id = p_project and owner_id = auth.uid()
  );
$$ language sql stable security definer set search_path = public;

-- ---------------------------------------------------------------------
-- roles: open roles are the uncast credits
-- ---------------------------------------------------------------------

create table public.roles (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  lane public.lane not null,
  title text not null,
  description text,
  status public.role_status not null default 'open',
  member_id uuid references public.profiles(id),
  source_version integer not null default 1,
  created_at timestamptz not null default now(),
  constraint cast_role_has_member check (status = 'open' or member_id is not null)
);

-- ---------------------------------------------------------------------
-- interest: typed interest, kept apart from badges
-- ---------------------------------------------------------------------

create table public.interest (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  member_id uuid not null references public.profiles(id) on delete cascade,
  type public.interest_type not null,
  created_at timestamptz not null default now(),
  unique (project_id, member_id, type)
);

-- ---------------------------------------------------------------------
-- checkpoints: never confirmed by the owner alone
-- ---------------------------------------------------------------------

create table public.checkpoints (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  checkpoint public.venture_checkpoint not null,
  reached_on timestamptz not null default now(),
  confirmed_by uuid references public.profiles(id),
  evidence_link text,
  unique (project_id, checkpoint),
  -- Signal is recorded by the platform; Cast follows from accepted roles.
  -- Working and Proof always need a named person to confirm them.
  constraint working_proof_need_confirmer check (
    checkpoint in ('signal', 'cast') or confirmed_by is not null
  )
);

create function public.checkpoint_not_owner_confirmed()
returns trigger as $$
begin
  if new.confirmed_by is not null and exists (
    select 1 from public.projects
    where id = new.project_id and owner_id = new.confirmed_by
  ) then
    raise exception 'a checkpoint cannot be confirmed by the project owner';
  end if;
  return new;
end;
$$ language plpgsql security definer set search_path = public;

create trigger checkpoints_not_owner_confirmed
  before insert or update on public.checkpoints
  for each row execute function public.checkpoint_not_owner_confirmed();

-- ---------------------------------------------------------------------
-- episodes: Progress, Challenge, Pivot, Ask
-- ---------------------------------------------------------------------

create table public.episodes (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  type public.episode_type not null,
  body text not null,
  source_language public.language_tag not null,
  source_version integer not null default 1,
  opened_role_id uuid references public.roles(id) on delete set null,
  created_by uuid not null references public.profiles(id),
  created_at timestamptz not null default now(),
  constraint only_challenge_opens_role check (opened_role_id is null or type = 'challenge')
);

-- ---------------------------------------------------------------------
-- matches: every suggestion carries a one-line reason
-- ---------------------------------------------------------------------

create table public.matches (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  role_id uuid references public.roles(id) on delete cascade,
  member_id uuid not null references public.profiles(id) on delete cascade,
  reason text not null check (length(trim(reason)) > 0),
  status public.match_status not null default 'suggested',
  created_at timestamptz not null default now(),
  unique nulls not distinct (project_id, role_id, member_id)
);

-- Members may accept or decline their own suggestions, nothing more.
create function public.matches_member_status_only()
returns trigger as $$
begin
  if auth.role() <> 'service_role' and not public.is_staff() then
    if new.project_id <> old.project_id
      or new.role_id is distinct from old.role_id
      or new.member_id <> old.member_id
      or new.reason <> old.reason
      or new.created_at <> old.created_at then
      raise exception 'members can only accept or decline a match';
    end if;
  end if;
  return new;
end;
$$ language plpgsql security definer set search_path = public;

create trigger matches_member_status_only
  before update on public.matches
  for each row execute function public.matches_member_status_only();

-- ---------------------------------------------------------------------
-- artifacts: attachable at any stage
-- ---------------------------------------------------------------------

create table public.artifacts (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  kind public.artifact_kind not null,
  title text,
  url text,
  storage_path text,
  added_by uuid not null references public.profiles(id),
  created_at timestamptz not null default now(),
  constraint artifact_has_location check (url is not null or storage_path is not null)
);

-- ---------------------------------------------------------------------
-- translations: one row per record, field and language
-- ---------------------------------------------------------------------

create table public.translations (
  id uuid primary key default gen_random_uuid(),
  record_type text not null,
  record_id uuid not null,
  field text not null,
  language public.language_tag not null,
  text text not null,
  source_version integer not null,
  machine_translated boolean not null default true,
  corrected_by_owner boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (record_type, record_id, field, language)
);

create trigger translations_set_updated_at
  before update on public.translations
  for each row execute function public.set_updated_at();

-- An owner's correction is never overwritten by the machine. Machine
-- writes come through the service role; against a corrected row they
-- leave it as it is, so a translation upsert can never clobber it.
create function public.translations_keep_owner_corrections()
returns trigger as $$
begin
  if old.corrected_by_owner then
    if auth.role() = 'service_role' then
      return old;
    end if;
    if not new.corrected_by_owner then
      raise exception 'an owner correction cannot be reverted to machine text';
    end if;
  end if;
  return new;
end;
$$ language plpgsql security definer set search_path = public;

create trigger translations_keep_owner_corrections
  before update on public.translations
  for each row execute function public.translations_keep_owner_corrections();

-- ---------------------------------------------------------------------
-- audit_log: every admin action, append-only
-- ---------------------------------------------------------------------

create table public.audit_log (
  id bigint generated always as identity primary key,
  actor_id uuid references public.profiles(id),
  action text not null,
  target_type text,
  target_id uuid,
  detail jsonb not null default '{}',
  created_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------
-- Profiles: guard member fields, and let members read published profiles
-- ---------------------------------------------------------------------

-- Members edit their own profile through the existing update policy, but
-- the school, approval status and founding flag are set by the gate and
-- by admins only. (Role is already guarded by the existing trigger.)
create function public.guard_member_fields()
returns trigger as $$
begin
  if auth.role() <> 'service_role' and not public.is_staff() then
    if new.school_id is distinct from old.school_id
      or new.member_status <> old.member_status
      or new.is_founding_member <> old.is_founding_member then
      raise exception 'school, member status and founding flag are set by admins';
    end if;
  end if;
  new.updated_at = now();
  return new;
end;
$$ language plpgsql security definer set search_path = public;

create trigger profiles_guard_member_fields
  before update on public.profiles
  for each row execute function public.guard_member_fields();

create policy "members read published profiles"
  on public.profiles for select
  using (profile_published and public.is_member());

create policy "admins update profiles"
  on public.profiles for update
  using (public.is_staff())
  with check (public.is_staff());

-- ---------------------------------------------------------------------
-- Row-level security on every new table
-- ---------------------------------------------------------------------

alter table public.schools enable row level security;
alter table public.sponsors enable row level security;
alter table public.badges enable row level security;
alter table public.invitations enable row level security;
alter table public.categories enable row level security;
alter table public.projects enable row level security;
alter table public.roles enable row level security;
alter table public.interest enable row level security;
alter table public.checkpoints enable row level security;
alter table public.episodes enable row level security;
alter table public.matches enable row level security;
alter table public.artifacts enable row level security;
alter table public.translations enable row level security;
alter table public.audit_log enable row level security;

-- schools: public (the front page and the join page name them)
create policy "schools are publicly readable"
  on public.schools for select using (true);
create policy "admins manage schools"
  on public.schools for all
  using (public.is_staff()) with check (public.is_staff());

-- sponsors
create policy "members read their own sponsorship"
  on public.sponsors for select using (member_id = auth.uid());
create policy "admins manage sponsors"
  on public.sponsors for all
  using (public.is_staff()) with check (public.is_staff());

-- badges: members read verified badges and their own; claim only as pending
create policy "members read verified badges"
  on public.badges for select
  using (member_id = auth.uid() or (status = 'verified' and public.is_member()));
create policy "members claim their own badges as pending"
  on public.badges for insert
  with check (
    member_id = auth.uid()
    and status = 'pending'
    and verified_by is null
    and verified_on is null
  );
create policy "members withdraw their own pending badges"
  on public.badges for delete
  using (member_id = auth.uid() and status = 'pending');
create policy "admins manage badges"
  on public.badges for all
  using (public.is_staff())
  with check (public.is_staff() and (verified_by is null or verified_by = auth.uid()));

-- invitations: senders see their own; issuing and quotas arrive at checkpoint 2
create policy "senders read their own invitations"
  on public.invitations for select using (sender_id = auth.uid());
create policy "admins manage invitations"
  on public.invitations for all
  using (public.is_staff()) with check (public.is_staff());

-- categories: public
create policy "categories are publicly readable"
  on public.categories for select using (true);
create policy "admins manage categories"
  on public.categories for all
  using (public.is_staff()) with check (public.is_staff());

-- projects: members read published ones; owners write their own
create policy "members read published projects"
  on public.projects for select
  using (
    owner_id = auth.uid()
    or public.is_staff()
    or (status = 'published' and public.is_member())
  );
create policy "members post their own projects"
  on public.projects for insert
  with check (
    owner_id = auth.uid()
    and public.is_member()
    and (kind = 'project' or public.has_verified_badge(auth.uid(), array['ground', 'capital']::public.lane[]))
  );
create policy "owners update their own projects"
  on public.projects for update
  using (owner_id = auth.uid())
  with check (
    owner_id = auth.uid()
    and (kind = 'project' or public.has_verified_badge(auth.uid(), array['ground', 'capital']::public.lane[]))
  );
create policy "admins manage projects"
  on public.projects for all
  using (public.is_staff()) with check (public.is_staff());

-- roles
create policy "roles are visible with their project"
  on public.roles for select using (public.can_view_project(project_id));
create policy "owners manage their project roles"
  on public.roles for all
  using (public.owns_project(project_id))
  with check (public.owns_project(project_id));
create policy "admins manage roles"
  on public.roles for all
  using (public.is_staff()) with check (public.is_staff());

-- interest: one of each type per member per project, never on your own
create policy "members read their own interest"
  on public.interest for select
  using (member_id = auth.uid() or public.owns_project(project_id) or public.is_staff());
create policy "members signal interest"
  on public.interest for insert
  with check (
    member_id = auth.uid()
    and public.is_member()
    and public.can_view_project(project_id)
    and not public.owns_project(project_id)
  );
create policy "members withdraw their own interest"
  on public.interest for delete using (member_id = auth.uid());

-- checkpoints: written by admins and, later, platform jobs (service role)
create policy "checkpoints are visible with their project"
  on public.checkpoints for select using (public.can_view_project(project_id));
create policy "admins manage checkpoints"
  on public.checkpoints for all
  using (public.is_staff()) with check (public.is_staff());

-- episodes
create policy "episodes are visible with their project"
  on public.episodes for select using (public.can_view_project(project_id));
create policy "owners post episodes"
  on public.episodes for insert
  with check (created_by = auth.uid() and public.owns_project(project_id));
create policy "admins manage episodes"
  on public.episodes for all
  using (public.is_staff()) with check (public.is_staff());

-- matches: suggested by the nightly job (service role)
create policy "members read their own matches"
  on public.matches for select using (member_id = auth.uid());
create policy "members answer their own matches"
  on public.matches for update
  using (member_id = auth.uid()) with check (member_id = auth.uid());
create policy "admins manage matches"
  on public.matches for all
  using (public.is_staff()) with check (public.is_staff());

-- artifacts
create policy "artifacts are visible with their project"
  on public.artifacts for select using (public.can_view_project(project_id));
create policy "owners add artifacts"
  on public.artifacts for insert
  with check (added_by = auth.uid() and public.owns_project(project_id));
create policy "owners remove artifacts"
  on public.artifacts for delete using (public.owns_project(project_id));
create policy "admins manage artifacts"
  on public.artifacts for all
  using (public.is_staff()) with check (public.is_staff());

-- translations: written by the server (service role); members read them,
-- and anyone reads translations of public records (schools, categories)
create policy "translations are readable"
  on public.translations for select
  using (record_type in ('school', 'category') or public.is_member());
create policy "admins manage translations"
  on public.translations for all
  using (public.is_staff()) with check (public.is_staff());

-- audit_log: admins read and append; no one edits or deletes
create policy "admins read the audit log"
  on public.audit_log for select using (public.is_staff());
create policy "admins append to the audit log"
  on public.audit_log for insert
  with check (public.is_staff() and actor_id = auth.uid());
