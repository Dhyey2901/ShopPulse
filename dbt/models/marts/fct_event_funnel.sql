-- Distinct users reaching each stage of the shopping funnel. stage_order
-- lets the dashboard sort the funnel correctly (home -> product -> cart
-- -> purchase) instead of alphabetically.
with events as (
    select * from {{ ref('stg_events') }}
),

funnel_stages as (
    select
        'home' as event_type,
        1 as stage_order
    union all
    select
        'product' as event_type,
        2 as stage_order
    union all
    select
        'cart' as event_type,
        3 as stage_order
    union all
    select
        'purchase' as event_type,
        4 as stage_order
)

select
    f.event_type,
    f.stage_order,
    count(distinct e.user_id) as distinct_users,
    count(*) as event_count
from funnel_stages as f
left join events as e on f.event_type = e.event_type
group by 1, 2
