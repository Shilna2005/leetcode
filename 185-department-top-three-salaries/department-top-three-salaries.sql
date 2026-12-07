WITH EmployeeDetails AS(
    SELECT 
    d.name as Department,
    e.name as Employee,
    e.salary as Salary,
    DENSE_RANK() 
    OVER(
         PARTITION BY d.name
         ORDER BY e.salary DESC
    ) AS ranking
    FROM Employee e
    LEFT JOIN Department d
    ON e.departmentId = d.id
)
SELECT Department,Employee,Salary
FROM EmployeeDetails
WHERE ranking <=3;
