select d.drug_id, count(distinct s.severity)
from drugs d
join diseases s
on d.drug_id = s.drug_id
group by d.drug_id