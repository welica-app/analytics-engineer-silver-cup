select p.question, p.month, p.town, p.pianos as on_paper, count(j.job_id) as report_says,
  case when count(j.job_id) = p.pianos then 'same' else 'different' end as result
from {{ ref('paper') }} as p
left join {{ ref('jobs_with_town') }} as j
  on j.town = p.town and substr(j.done_on, 1, 7) = p.month
group by p.question, p.month, p.town, p.pianos
order by p.question
