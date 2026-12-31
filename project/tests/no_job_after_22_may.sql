-- An example of a test. It lists the rows that are wrong.
-- The data ends on 22 May 2026, so a later job would be a typing mistake.
select job_id, done_on
from {{ ref('jobs') }}
where done_on > '2026-05-22'
