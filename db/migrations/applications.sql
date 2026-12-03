begin;

create schema if not exists jobs;

create type jobs.job_type as enum (
    'summer_internship', 'summer_job', 'full_time', 'part_time'
);

create type jobs.app_status as enum (
  'check_now', 'watch', 'to_apply', 'applied', 'test_case',
  'interview', 'offer', 'rejected', 'not_open', 'ongoing'
);

create type jobs.cv_version as enum ('sv', 'en');

create table jobs.applications (
    id uuid primary key default gen_random_uuid(),
    company text not null check (length(trim(company)) > 0),
    role text not null check (length(trim(role)) > 0),
    location text,
    type jobs.job_type,
    link text,
    opens date,
    deadline date,
    status jobs.app_status not null default 'check_now',
    applied_on date,
    next_step text,
    notes text,
    cv_version jobs.cv_version,
    letter_version text,
    posting_id uuid,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now(),
    unique (company, role)
);

create function jobs.set_updated_at() returns trigger
language plpgsql as $$
begin
    new.updated_at = now();
    return new;
end $$;

create trigger applications_set_updated_at
before update on jobs.applications
for each row execute function jobs.set_updated_at();

commit;
