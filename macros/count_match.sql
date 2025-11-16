{% test count_match(model, region1_raw, region2_raw) %}

    with region1 as (
        select count(*) as count_region1
        from {{ ref(region1_raw) }}
    ),
    region2 as (
        select count(*) as count_region2
        from {{ ref(region2_raw) }}
    ),
    convergence as (
        select count(*) as count_convergence
        from {{ model }}
    )

    select
        (r1.count_region1 + r2.count_region2) - c.count_convergence as mismatch_count
    from region1 r1, region2 r2, convergence c
    where (r1.count_region1 + r2.count_region2) != c.count_convergence

{% endtest %}