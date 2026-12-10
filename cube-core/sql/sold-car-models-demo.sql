begin;

alter table public.bulletins_log
    add column if not exists bull_id bigint,
    add column if not exists auto_firm_id integer,
    add column if not exists auto_model_id integer,
    add column if not exists city_id integer;

-- eleven model groups with distinct counts from 11 down to 1.
insert into public.bulletins_log (
    demo_event_id, bull_id, auto_firm_id, auto_model_id, city_id,
    firstdate, enterdate, new_type, is_deleted, bulletin_status, source_id, operation_id
)
select
    1000 + rank.rank_no * 100 + sale.sale_no,
    rank.rank_no * 100 + sale.sale_no,
    case when rank.rank_no <= 2 then 10 else 20 end,
    case when rank.rank_no <= 2 then 99 + rank.rank_no else 97 + rank.rank_no end,
    case when sale.sale_no % 2 = 0 then 1 else 2 end,
    null,
    case when sale.sale_no = 1 then timestamptz '2026-10-30 00:00+00'
         else timestamptz '2026-01-01 00:00+00' end,
    1,
    rank.rank_no = 3 and sale.sale_no = 1,
    case when rank.rank_no = 3 and sale.sale_no = 1 then 0 else 1 end,
    case when rank.rank_no = 3 and sale.sale_no = 1 then 3 else 1 end,
    case when rank.rank_no = 3 and sale.sale_no = 1 then 5 else 4 end
from generate_series(1, 11) as rank(rank_no)
cross join lateral generate_series(1, 12 - rank.rank_no) as sale(sale_no)
on conflict (demo_event_id) do nothing;

insert into public.bulletins_log (
    demo_event_id, bull_id, auto_firm_id, auto_model_id, city_id,
    enterdate, new_type, location_type, operation_id
)
values
    (3001, 101, 10, 100, 1, '2026-02-01 00:00+00', 1, 0, 5),
    (3002, 801, 10, 100, 3, '2026-02-01 00:00+00', 1, 0, 4),
    (3003, 802, 10, 100, 1, '2026-02-01 00:00+00', 0, 0, 4),
    (3004, 803, 10, 100, 1, '2026-02-01 00:00+00', 1, 1, 4),
    (3005, 804, 10, 100, 1, '2026-10-30 00:00:00.000001+00', 1, 0, 4),
    (3006, 805, 10, 100, 1, '2026-02-01 00:00+00', 1, 0, 2),
    (3007, 806, 10, 100, null, '2026-02-01 00:00+00', 1, 0, 4),
    (3008, 807, 10, 100, 1, '2025-12-31 23:59:59.999999+00', 1, 0, 4)
on conflict (demo_event_id) do nothing;

commit;
