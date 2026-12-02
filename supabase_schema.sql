-- Kør én gang i Supabase SQL Editor.
-- Tabellen ligger i sit eget skema, så den ikke støder sammen med andre apps' tabeller
-- i samme Supabase-projekt.
-- Bagefter: tilføj "rejseplanen" under Exposed schemas i projektets Data API-indstillinger.

create schema if not exists rejseplanen;

create table if not exists rejseplanen.train_delays (
    service_date date not null,
    train_number text not null,
    train_name text not null,
    scheduled_departure_roskilde timestamp not null,
    actual_departure_roskilde timestamp not null,
    departure_delay_minutes integer not null,
    scheduled_arrival_holbaek timestamp not null,
    actual_arrival_holbaek timestamp not null,
    arrival_delay_minutes integer not null,
    cancelled boolean not null default false,
    fetched_at timestamptz not null default now(),
    primary key (service_date, train_number)
);

-- Spærrer for adgang med den offentlige anon-nøgle.
alter table rejseplanen.train_delays enable row level security;

-- Et nyt skema får ingen rettigheder automatisk. Kun service_role (som scriptet bruger)
-- må læse og skrive. Den går uden om RLS, men skal stadig have adgang til skema og tabel.
grant usage on schema rejseplanen to service_role;
grant all on rejseplanen.train_delays to service_role;
