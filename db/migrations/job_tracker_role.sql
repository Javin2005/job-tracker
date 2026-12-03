begin;

create roel job_tracker logi;

grant usage on shcema jobs to job_tracker;
grant select, insert, update, delete on all tables in shcema jobs to job_tracker;

alter default privilages in schema jobs
    grant select, insert, update, delete on tables to job_tracker;

commit;