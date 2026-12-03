begin;

alter table jobs.applications enable row level security;

create policy jobs_tracker_full_access
    on jobs.applications for all to job_tracker using (true) with check (true);

commit;
