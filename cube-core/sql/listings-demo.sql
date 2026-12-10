begin;

create table if not exists public.regions (
    id integer primary key
);

create table if not exists public.cities (
    id integer primary key,
    region_id integer not null references public.regions (id)
);

create table if not exists public.bulletin_snapshots (
    demo_snapshot_id integer primary key,
    id bigint not null,
    firstdate timestamptz not null,
    inserted_date date not null,
    inserted_time timestamptz not null,
    city_id integer,
    category_id integer not null default 1,
    bulletin_status integer not null default 0,
    pay_status integer not null default 1,
    is_deleted boolean not null default false,
    is_damaged boolean not null default false,
    has_no_documents boolean not null default false,
    location_type integer not null default 0,
    new_type integer not null default 0
);

insert into public.regions (id) values (54), (99)
on conflict (id) do nothing;

insert into public.cities (id, region_id) values (1, 54), (2, 54), (3, 99)
on conflict (id) do nothing;

insert into public.bulletin_snapshots
    (demo_snapshot_id, id, firstdate, inserted_date, inserted_time, city_id)
values
    (1, 101, '2026-01-01 00:00+00', '2026-01-01', '2026-01-01 00:00+00', 1),
    (2, 101, '2026-01-01 00:00+00', '2026-01-01', '2026-01-01 12:00+00', 1),
    (3, 102, '2026-01-10 09:00+00', '2026-01-10', '2026-01-10 12:00+00', 2),
    (4, 103, '2026-01-11 09:00+00', '2026-01-11', '2026-01-11 12:00+00', 3),
    (5, 101, '2026-01-01 00:00+00', '2026-02-01', '2026-02-01 12:00+00', 1),
    (6, 104, '2026-10-30 00:00+00', '2026-10-30', '2026-10-30 00:00+00', 2),
    (7, 105, '2026-10-30 00:00+00', '2026-10-30', '2026-10-30 00:00:00.000001+00', 2),
    (8, 106, '2025-12-31 00:00+00', '2025-12-31', '2025-12-31 23:59:59.999999+00', 1),
    (9, 107, '2026-01-12 09:00+00', '2026-01-12', '2026-01-12 12:00+00', null)
on conflict (demo_snapshot_id) do nothing;

insert into public.bulletin_snapshots
    (demo_snapshot_id, id, firstdate, inserted_date, inserted_time, city_id, location_type, new_type, bulletin_status)
values
    (10, 108, '2026-01-12 00:00+00', '2026-01-12', '2026-01-12 12:00+00', 1, 1, 0, 0),
    (11, 109, '2026-01-12 00:00+00', '2026-01-12', '2026-01-12 12:00+00', 1, 0, 1, 0),
    (12, 110, '2026-01-12 00:00+00', '2026-01-12', '2026-01-12 12:00+00', 1, 0, 0, 1)
on conflict (demo_snapshot_id) do nothing;

commit;
