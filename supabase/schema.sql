create type application_status as enum
  ('saved', 'applied', 'oa', 'interview', 'offer', 'rejected', 'withdrawn');

create type event_type as enum
  ('applied', 'oa', 'interview', 'offer', 'rejection', 'follow_up', 'note');

create table profiles (
  id uuid primary key references auth.users on delete cascade,
  display_name text,
  target_season text,
  created_at timestamptz not null default now()
);

create table companies (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  name text not null,
  website text,
  priority int not null default 3 check (priority between 1 and 5),
  notes text,
  created_at timestamptz not null default now()
);

create table applications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  company_id uuid not null references companies on delete cascade,
  role_title text not null,
  link text,
  status application_status not null default 'saved',
  date_applied date,
  deadline date,
  source text,
  resume_version text,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table contacts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  company_id uuid references companies on delete set null,
  name text not null,
  role text,
  email text,
  linkedin text,
  how_met text,
  created_at timestamptz not null default now()
);

create table events (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  application_id uuid not null references applications on delete cascade,
  type event_type not null,
  happened_on date not null default current_date,
  notes text
);

create table reminders (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  application_id uuid not null references applications on delete cascade,
  due_on date not null,
  text text not null,
  done boolean not null default false
);

create index on companies (user_id);
create index on applications (user_id, status);
create index on applications (user_id, deadline);
create index on contacts (user_id);
create index on events (application_id);
create index on reminders (user_id, due_on) where not done;

alter table profiles enable row level security;
alter table companies enable row level security;
alter table applications enable row level security;
alter table contacts enable row level security;
alter table events enable row level security;
alter table reminders enable row level security;

create policy "own profile" on profiles
  for all using (id = auth.uid()) with check (id = auth.uid());

create policy "own rows" on companies
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own rows" on applications
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own rows" on contacts
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own rows" on events
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own rows" on reminders
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());

create function set_updated_at() returns trigger
language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger applications_updated_at
  before update on applications
  for each row execute function set_updated_at();

create function handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into profiles (id) values (new.id);
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function handle_new_user();
