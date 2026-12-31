select j.job_id, j.done_on, j.tuner_id, t.town
from {{ ref('jobs') }} as j
left join {{ ref('tuners') }} as t
  on t.tuner_id = j.tuner_id
