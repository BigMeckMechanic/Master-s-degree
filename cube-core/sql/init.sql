create table public.bulls_favorites_change_log (
    datetime timestamptz not null,
    myid bigint,
    change_type text not null
);

insert into public.bulls_favorites_change_log (datetime, myid, change_type)
values
    ('2026-10-31 23:59:59+00', 0, 'add'),
    ('2026-11-01 00:00:00+00', 0, 'add'),
    ('2026-11-01 09:00:00+00', 42, 'add'),
    ('2026-11-01 10:00:00+00', 42, 'add'),
    ('2026-11-01 11:00:00+00', null, 'add'),
    ('2026-11-01 12:00:00+00', 42, 'remove'),
    ('2026-11-02 08:00:00+00', 0, 'add'),
    ('2026-11-02 09:00:00+00', 0, 'add'),
    ('2026-11-02 10:00:00+00', 17, 'add'),
    ('2026-11-03 08:00:00+00', 0, 'remove');
