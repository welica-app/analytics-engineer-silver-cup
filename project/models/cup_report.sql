select town, count(*) as pianos
from {{ ref('jobs_with_town') }}
where done_on >= '2025-01-01' and done_on < '2026-01-01'
group by town
order by pianos desc
