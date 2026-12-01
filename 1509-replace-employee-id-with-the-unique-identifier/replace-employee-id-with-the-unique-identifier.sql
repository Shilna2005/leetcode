select EUNI.unique_id, E.name
from employees E
left join employeeuni EUNI
on E.id = EUNI.id 
