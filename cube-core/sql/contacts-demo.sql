begin;

create table if not exists public.bulls_contacts_clicks (
    demo_event_id integer primary key,
    datetime timestamptz not null,
    user_id bigint,
    phone_shown integer not null,
    phones_mangled integer not null,
    bot_weight integer not null,
    user_agent text not null,
    ip_numeric bigint not null
);

insert into public.bulls_contacts_clicks
    (demo_event_id, datetime, user_id, phone_shown, phones_mangled, bot_weight, user_agent, ip_numeric)
values
    (1, '2026-10-02 08:00:00+00', 42, 1, 0, 0, 'demo-browser', 1),
    (2, '2026-10-03 08:00:00+00', 23, 1, 0, 0, 'demo-browser', 1),
    (3, '2026-10-04 08:00:00+00', 23, 1, 0, 0, 'demo-browser', 1),
    (4, '2026-10-01 00:00:00+00', 99, 1, 0, 0, 'demo-browser', 1),
    (5, '2026-10-04 08:00:00+00', 88, 1, 0, 1, 'demo-browser', 1),
    (6, '2026-10-04 08:00:00+00', 0, 1, 0, 0, 'demo-browser', 1),
    (7, '2026-10-04 08:00:00+00', 25486660, 1, 0, 0, 'demo-browser', 1),
    (8, '2026-10-04 08:00:00+00', 87, 0, 0, 0, 'demo-browser', 1),
    (9, '2026-10-04 08:00:00+00', 86, 1, 1, 0, 'demo-browser', 1),
    (10, '2026-10-04 08:00:00+00', 85, 1, 0, 0, 'drom_production_test', 1),
    (11, '2026-10-04 08:00:00+00', 84, 1, 0, 0, 'demo-browser', 2130706433),
    (12, '2026-10-01 00:00:00.000001+00', 24, 1, 0, 0, 'demo-browser', 1)
on conflict (demo_event_id) do nothing;

commit;
