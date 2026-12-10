begin;

alter table public.bulls_contacts_clicks add column if not exists ring text;

update public.bulls_contacts_clicks
set ring = case demo_event_id when 1 then 'a' when 2 then 'a' when 3 then 'b'
    when 6 then 'anonymous' else 'ring-' || demo_event_id::text end
where ring is null;

create table if not exists public.draniki (
    demo_event_id integer primary key,
    eventdate date not null,
    inserttime timestamptz not null,
    ring text,
    myid bigint,
    project text not null,
    section text not null,
    category text not null,
    action text not null,
    label text not null,
    extra jsonb
);

insert into public.draniki
    (demo_event_id, eventdate, inserttime, ring, project, section, category, action, label, extra)
select demo_id, '2026-09-10', '2026-09-10 00:00+00', ring, project, 'auto',
       'параметры поиска', 'нажатие', 'показать объявления', extra::jsonb
from (values
    (1, 'a', 'drom_auto', '{"min_price":"200000","count_options":"2","count_bulls":"5"}'),
    (2, 'a', 'drom_auto', '{"min_price":"300000","count_options":"0"}'),
    (3, 'b', 'drom_auto', '{"min_price":"100000","count_options":"0"}'),
    (4, 'c', 'other', '{"min_price":"999999"}')
) as events(demo_id, ring, project, extra)
on conflict (demo_event_id) do nothing;

insert into public.draniki
    (demo_event_id, eventdate, inserttime, ring, project, section, category, action, label)
select demo_id, '2026-10-10', '2026-10-10 00:00+00', ring, project, section,
       'поиск объявлений', 'сортировка', label
from (values
    (10, 'a', 'drom_auto', 'auto', 'с низкой ценой'),
    (11, 'a', 'drom_auto', 'auto', 'с низкой ценой'),
    (12, 'b', 'drom_auto', 'auto', 'иная сортировка'),
    (13, 'c', 'drom_auto', 'moto', 'с низкой ценой'),
    (14, 'd', 'drom_auto', 'auto', 'иная сортировка'),
    (15, 'e', 'other', 'auto', 'с низкой ценой')
) as events(demo_id, ring, project, section, label)
on conflict (demo_event_id) do nothing;

insert into public.draniki
    (demo_event_id, eventdate, inserttime, myid, project, section, category, action, label)
select demo_id, (click_time::timestamptz at time zone 'utc')::date, click_time::timestamptz,
       myid, 'drom_auto', 'auto', 'поиск объявлений', 'нажатие',
       'Короткий фильтр: дополнительные параметры поиска'
from (values
    (21, '2026-09-09 00:00+00', 601), (22, '2026-09-09 01:00+00', 601),
    (23, '2026-09-11 00:00+00', 602), (24, '2026-09-09 00:00+00', 603),
    (25, '2026-09-03 00:00+00', 604), (26, '2026-08-31 23:59+00', 605)
) as events(demo_id, click_time, myid)
on conflict (demo_event_id) do nothing;

create table if not exists public.balance_operations_log (
    demo_event_id integer primary key,
    user_id bigint,
    enterdate timestamptz not null,
    operation_id integer not null
);

insert into public.balance_operations_log (demo_event_id, user_id, enterdate, operation_id)
values
    (1, 601, '2026-09-10 00:00+00', 393), (2, 602, '2026-09-10 00:00+00', 393),
    (3, 603, '2026-08-01 00:00+00', 393), (4, 603, '2026-09-10 00:00+00', 393),
    (5, 604, '2026-09-10 00:00+00', 393), (6, 605, '2026-09-02 00:00+00', 393),
    (7, 606, '2026-09-10 00:00+00', 393), (8, 607, '2026-09-10 00:00+00', 392)
on conflict (demo_event_id) do nothing;

commit;
