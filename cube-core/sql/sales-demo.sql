begin;

create table if not exists public.bulletins_log (
    demo_event_id integer primary key,
    firstdate timestamptz,
    enterdate timestamptz not null,
    new_type integer not null,
    category_id integer not null default 1,
    location_type integer not null default 0,
    pay_status integer not null default 1,
    is_damaged boolean not null default false,
    has_no_documents boolean not null default false,
    is_deleted boolean not null default false,
    bulletin_status integer not null default 1,
    source_id integer not null default 1,
    operation_id integer not null default 4
);

insert into public.bulletins_log (demo_event_id, firstdate, enterdate, new_type)
values
    (1, '2025-01-01 08:00+00', '2025-01-03 08:00+00', 0),
    (2, '2025-01-01 08:00+00', '2025-01-05 09:00+00', 0),
    (3, '2025-01-01 08:00+00', '2025-01-02 08:00+00', 1),
    (4, '2025-01-31 23:00+00', '2025-02-01 01:00+00', 0),
    (5, null, '2025-01-04 08:00+00', 0),
    (6, '2025-12-25 00:00+00', '2026-01-01 00:00+00', 0),
    (7, '2025-12-22 00:00+00', '2026-01-01 00:00+00', 1),
    (8, '2024-12-01 00:00+00', '2024-12-31 23:59+00', 0),
    (12, '2025-12-28 23:59:59.999999+00', '2025-12-31 23:59:59.999999+00', 1)
on conflict (demo_event_id) do nothing;

insert into public.bulletins_log
    (demo_event_id, firstdate, enterdate, new_type, is_deleted, bulletin_status, source_id, operation_id)
values
    (9, '2025-02-01 00:00+00', '2025-02-06 00:00+00', 1, true, 0, 3, 5),
    (10, '2025-01-01 00:00+00', '2025-01-25 00:00+00', 0, true, 1, 1, 4),
    (11, '2025-01-01 00:00+00', '2025-01-25 00:00+00', 0, false, 1, 1, 2)
on conflict (demo_event_id) do nothing;

commit;
