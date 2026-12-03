begin;

create role job_tracker login;

grant usage on schema jobs to job_tracker;
grant select, insert, update, delete on all tables in schema jobs to job_tracker;

alter default privileges in schema jobs
    grant select, insert, update, delete on tables to job_tracker;

commit;
