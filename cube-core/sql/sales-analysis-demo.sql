begin;

alter table public.bulletins_log
    add column if not exists id bigint,
    add column if not exists user_id bigint,
    add column if not exists bulletin_diff_fields text[],
    add column if not exists price bigint,
    add column if not exists dealer_id bigint;

create table if not exists public.dealers (
    id bigint primary key,
    public_name text
);

insert into public.dealers (id, public_name) values (138394, 'дилер а'), (900, 'дилер б')
on conflict (id) do nothing;

update public.bulletins_log
set price = case when enterdate >= timestamptz '2026-10-01 00:00+00' then 2000000
                 when demo_event_id % 2 = 0 then 1100000 else 1300000 end
where demo_event_id >= 1101 and demo_event_id <= 2101;

update public.bulletins_log set price = 900000 where demo_event_id = 3001;

insert into public.bulletins_log (
    demo_event_id, bull_id, city_id, auto_firm_id, auto_model_id, enterdate, new_type, dealer_id, price
)
select 4000 + period.period_no * 100 + brand.firm_id * 10 + sale.sale_no,
       4000 + period.period_no * 100 + brand.firm_id * 10 + sale.sale_no,
       1, brand.firm_id, 100, period.enterdate, 0, 138394,
       (array[500000, 1000000, 1500000, 2000000, 5000000, 5000001])[brand.firm_id]
from (values (0, timestamptz '2026-08-03 00:00+00'), (1, timestamptz '2026-09-10 00:00+00'))
    as period(period_no, enterdate)
cross join generate_series(1, 6) as brand(firm_id)
cross join lateral generate_series(1, 7 - brand.firm_id) as sale(sale_no)
on conflict (demo_event_id) do nothing;

insert into public.bulletins_log (
    demo_event_id, bull_id, city_id, auto_firm_id, auto_model_id, enterdate, new_type, dealer_id, price
)
values
    (4301, 4011, 1, 1, 100, '2026-08-04 00:00+00', 0, 138394, 500000),
    (4302, 4302, 1, 1, 100, '2026-08-05 00:00+00', 0, 900, 600000),
    (4303, 4303, 1, 1, 100, '2026-08-06 00:00+00', 0, 0, 500000),
    (4304, 4304, 1, 1, 100, '2026-08-07 00:00+00', 0, 0, null),
    (4305, 4305, 3, 1, 100, '2026-08-08 00:00+00', 0, 900, 600000)
on conflict (demo_event_id) do nothing;

insert into public.bulletins_log (demo_event_id, id, enterdate, new_type)
values
    (4501, 810, '2026-11-01 00:00+00', 1), (4502, 810, '2026-11-01 00:20+00', 1),
    (4503, 811, '2026-11-01 00:30+00', 1), (4504, 810, '2026-11-01 01:00+00', 1)
on conflict (demo_event_id) do nothing;

insert into public.bulletins_log (demo_event_id, user_id, enterdate, new_type, bulletin_diff_fields, operation_id)
values
    (4601, 701, now() - interval '1 day', 1, array['vin'], 2),
    (4602, 701, now() - interval '2 days', 1, array['vin', 'price'], 2),
    (4603, 702, now() - interval '6 days', 1, array['vin'], 2),
    (4604, 703, now() - interval '8 days', 1, array['vin'], 2),
    (4605, 704, now() + interval '1 day', 1, array['vin'], 2),
    (4606, 705, now() - interval '1 day', 1, array['price'], 2)
on conflict (demo_event_id) do update set enterdate = excluded.enterdate;

commit;
