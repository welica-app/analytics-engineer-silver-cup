select job_id, tuner_id, town
from {{ ref('jobs_with_town') }}
where done_on = '2025-12-13'
order by job_id
