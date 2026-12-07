CREATE TABLE region (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE gym (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  region_id INTEGER NOT NULL,
  badge_order INTEGER NOT NULL,
  type TEXT NOT NULL,
  CHECK (
    badge_order BETWEEN 1 AND 8
  ),
  CHECK (
    type IN (
      'Normal',
      'Fire',
      'Water',
      'Electric',
      'Grass',
      'Ice',
      'Fighting',
      'Poison',
      'Ground',
      'Flying',
      'Psychic',
      'Bug',
      'Rock',
      'Ghost',
      'Dragon',
      'Dark',
      'Steel',
      'Fairy'
    )
  ),
  UNIQUE (region_id, badge_order),
  UNIQUE (region_id, name),
  FOREIGN KEY (region_id) REFERENCES region(id) ON DELETE RESTRICT ON UPDATE RESTRICT
);

CREATE TABLE team (id INTEGER PRIMARY KEY, name TEXT NOT NULL);

CREATE TABLE combatant (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  role TEXT NOT NULL,
  team_id INTEGER NOT NULL UNIQUE,
  gym_id INTEGER,
  CHECK (role IN ('leader', 'fan', 'challenger')),
  CHECK (
    (
      role IN ('leader', 'fan')
      AND gym_id IS NOT NULL
    )
    OR (
      role = 'challenger'
      AND gym_id IS NULL
    )
  ),
  FOREIGN KEY (team_id) REFERENCES team(id) ON DELETE RESTRICT ON UPDATE RESTRICT,
  FOREIGN KEY (gym_id) REFERENCES gym(id) ON DELETE RESTRICT ON UPDATE RESTRICT
);

CREATE UNIQUE INDEX one_leader_per_gym ON combatant(gym_id)
WHERE role = 'leader';

CREATE TABLE pokemon (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  team_id INTEGER NOT NULL,
  primary_type TEXT NOT NULL,
  secondary_type TEXT,
  lvl INTEGER NOT NULL,
  hp INTEGER NOT NULL,
  slot INTEGER NOT NULL,
  CHECK (
    primary_type IN (
      'Normal',
      'Fire',
      'Water',
      'Electric',
      'Grass',
      'Ice',
      'Fighting',
      'Poison',
      'Ground',
      'Flying',
      'Psychic',
      'Bug',
      'Rock',
      'Ghost',
      'Dragon',
      'Dark',
      'Steel',
      'Fairy'
    )
  ),
  CHECK (
    secondary_type IS NULL
    OR secondary_type IN (
      'Normal',
      'Fire',
      'Water',
      'Electric',
      'Grass',
      'Ice',
      'Fighting',
      'Poison',
      'Ground',
      'Flying',
      'Psychic',
      'Bug',
      'Rock',
      'Ghost',
      'Dragon',
      'Dark',
      'Steel',
      'Fairy'
    )
  ),
  CHECK (
    lvl BETWEEN 1 AND 50
  ),
  CHECK (hp > 0),
  CHECK (
    slot BETWEEN 1 AND 6
  ),
  UNIQUE (team_id, slot),
  CHECK (
    secondary_type IS NULL
    OR secondary_type <> primary_type
  ),
  FOREIGN KEY (team_id) REFERENCES team(id) ON DELETE RESTRICT ON UPDATE RESTRICT
);

CREATE TABLE combat (
  id INTEGER PRIMARY KEY,
  combatant1_id INTEGER NOT NULL,
  combatant2_id INTEGER NOT NULL,
  combat_date TEXT NOT NULL,
  victory_id INTEGER NOT NULL,
  CHECK (combatant1_id <> combatant2_id),
  CHECK (victory_id IN (combatant1_id, combatant2_id)),
  CHECK (combat_date = date(combat_date)),
  FOREIGN KEY (combatant1_id) REFERENCES combatant(id) ON DELETE RESTRICT ON UPDATE RESTRICT,
  FOREIGN KEY (combatant2_id) REFERENCES combatant(id) ON DELETE RESTRICT ON UPDATE RESTRICT,
  FOREIGN KEY (victory_id) REFERENCES combatant(id) ON DELETE RESTRICT ON UPDATE RESTRICT
);