create extension if not exists vector;

create table if not exists users (
  id uuid primary key,
  created_at timestamptz not null default now()
);

create table if not exists activities (
  id uuid primary key,
  user_id uuid references users(id),
  text text not null,
  embedding vector(3072),
  novelty_score double precision not null,
  similarity_score double precision not null,
  semantic_cluster text not null,
  confidence_score double precision not null,
  xp_awarded integer not null,
  created_at timestamptz not null,
  updated_at timestamptz not null default now()
);

create table if not exists activity_dimensions (
  activity_id uuid primary key references activities(id) on delete cascade,
  mental_effort double precision not null,
  physical_effort double precision not null,
  discipline double precision not null,
  career_value double precision not null,
  health_value double precision not null,
  creativity double precision not null,
  social_value double precision not null,
  recovery_value double precision not null,
  harmfulness double precision not null,
  meaning double precision not null
);

create table if not exists stats (
  user_id uuid not null references users(id),
  stat_key text not null,
  value double precision not null default 0,
  updated_at timestamptz not null default now(),
  primary key (user_id, stat_key)
);

-- gemini-embedding-001 returns 3072 dimensions. pgvector's ivfflat index
-- limit is lower than that, so MVP stores vectors first and can add a
-- reduced-dimension index later if needed.
