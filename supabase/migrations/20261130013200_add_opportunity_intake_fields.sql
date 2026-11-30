-- KairoSphere Stage 1 opportunity intake.
-- Review-only until explicitly approved and applied through the Supabase migration workflow.
-- Adds nullable intake details so unknown client facts remain unknown.
-- The amount nullability change aligns the database with the domain's "unknown amount" behavior.

alter table public.opportunities
  add column if not exists organization text,
  add column if not exists contact_name text,
  add column if not exists lead_source text,
  add column if not exists problem_statement text,
  add column if not exists current_process text,
  add column if not exists business_impact text,
  add column if not exists urgency text not null default 'unknown',
  add column if not exists problem_duration text not null default 'unknown',
  add column if not exists desired_outcome text,
  add column if not exists received_date date,
  add column if not exists next_follow_up date;

alter table public.opportunities
  alter column amount drop not null;

-- Add enum constraints idempotently. Existing unknown values must be reviewed before
-- applying these constraints; this migration does not rewrite user data.
do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'opportunities_urgency_check'
      and conrelid = 'public.opportunities'::regclass
  ) then
    alter table public.opportunities
      add constraint opportunities_urgency_check
      check (urgency in ('unknown', 'low', 'normal', 'high', 'critical'));
  end if;

  if not exists (
    select 1 from pg_constraint
    where conname = 'opportunities_problem_duration_check'
      and conrelid = 'public.opportunities'::regclass
  ) then
    alter table public.opportunities
      add constraint opportunities_problem_duration_check
      check (problem_duration in ('unknown', 'one_off', 'recurring'));
  end if;
end
$$;

comment on column public.opportunities.organization is 'Organization name/reference supplied during opportunity intake; unknown remains NULL.';
comment on column public.opportunities.contact_name is 'Contact name supplied during opportunity intake; unknown remains NULL.';
comment on column public.opportunities.lead_source is 'Lead source supplied during opportunity intake; unknown remains NULL.';
comment on column public.opportunities.problem_statement is 'Client-stated problem; do not replace with internal assumptions.';
comment on column public.opportunities.current_process is 'Current process as described by the prospect.';
comment on column public.opportunities.business_impact is 'Business impact as described or explicitly qualified.';
comment on column public.opportunities.urgency is 'Intake urgency: unknown, low, normal, high, or critical.';
comment on column public.opportunities.problem_duration is 'Problem duration: unknown, one_off, or recurring.';
comment on column public.opportunities.desired_outcome is 'Desired outcome as stated by the prospect.';
comment on column public.opportunities.received_date is 'Date the opportunity was received, if known.';
comment on column public.opportunities.next_follow_up is 'Next follow-up date, if agreed or planned.';
