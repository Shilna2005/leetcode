with dailySales as(
    select visited_on,sum(amount) as amount
    from customer 
    group by visited_on
)
, cte as(
    select visited_on,sum(amount) over(order by visited_on rows between 6 preceding and current row) as amount,
    count(*) over(order by visited_on rows between 6 preceding and current row) as rows_count
    from dailySales
)
select visited_on, amount, round(amount::numeric/7,2) as average_amount
from cte
where rows_count=7
order by visited_on;