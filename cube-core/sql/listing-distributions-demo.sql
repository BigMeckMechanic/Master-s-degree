begin;

create table if not exists public.bulletins (
    id bigint primary key,
    category_id integer not null,
    info text,
    user_id bigint,
    dealer_id bigint not null default 0,
    dealer_status integer not null default 0,
    location_type integer not null default 0,
    is_actual boolean not null default true,
    pay_status integer not null default 1,
    is_damaged boolean not null default false,
    has_no_documents boolean not null default false,
    is_deleted boolean not null default false
);

insert into public.bulletins (id, category_id, info, user_id, dealer_id, dealer_status, location_type, is_actual)
values
    (201, 1, 'абвг', 501, 1, 2, 0, true),
    (202, 1, null, 501, 1, 2, 0, true),
    (203, 1, '12345678', 502, 2, 2, 0, true),
    (204, 1, '1234567890', 503, 3, 2, 1, true),
    (205, 2, '123', 503, 3, 2, 0, true),
    (206, 1, 'ignored', 503, 3, 2, 0, false)
on conflict (id) do nothing;

alter table public.bulletin_snapshots
    add column if not exists number_of_photos integer,
    add column if not exists auto_firm_id integer,
    add column if not exists auto_model_id integer;

insert into public.bulletin_snapshots (
    demo_snapshot_id, id, firstdate, inserted_date, inserted_time, city_id,
    number_of_photos, auto_firm_id, auto_model_id
)
values
    (201, 201, '2025-01-01 00:00+00', '2025-01-01', '2025-01-01 00:00+00', 1, 1, 10, 100),
    (202, 201, '2025-01-01 00:00+00', '2025-01-02', '2025-01-02 00:00+00', 1, 5, 10, 100),
    (203, 202, '2025-01-01 00:00+00', '2025-01-02', '2025-01-02 00:00+00', 1, null, 10, 101),
    (204, 205, '2025-01-01 00:00+00', '2025-01-02', '2025-01-02 00:00+00', 1, 3, 20, 200),
    (205, 801, '2026-09-01 00:00+00', '2026-10-10', '2026-10-10 00:00+00', 1, 2, 10, 100),
    (206, 801, '2026-09-01 00:00+00', '2026-10-11', '2026-10-11 00:00+00', 1, 2, 10, 100),
    (207, 802, '2026-09-01 00:00+00', '2026-10-11', '2026-10-11 00:00+00', 2, 2, 10, 100),
    (208, 803, '2026-09-01 00:00+00', '2026-10-11', '2026-10-11 00:00+00', 3, 2, 20, 200)
on conflict (demo_snapshot_id) do nothing;

update public.bulletin_snapshots set auto_firm_id = 20, auto_model_id = 200
where demo_snapshot_id = 6;

commit;
