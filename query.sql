CREATE SCHEMA mmorpg;

-- Эффекты
CREATE TABLE mmorpg.effects (
	effect_id SERIAL PRIMARY KEY,
	effect_name VARCHAR(32) NOT NULL,
	effect_description TEXT NOT NULL
);

-- Расы персонажей
CREATE TABLE mmorpg.races (
	race_id SERIAL PRIMARY KEY,
	race_name VARCHAR(32) NOT NULL,
	race_description TEXT NOT NULL,
	effect INT REFERENCES mmorpg.effects (effect_id)
);

-- Гильдии
CREATE TABLE mmorpg.guilds (
	guild_id SERIAL PRIMARY KEY,
	guild_name VARCHAR(32) NOT NULL,
	guild_description TEXT NOT NULL,
	effect INT REFERENCES mmorpg.effects (effect_id)
);

-- Кланы
CREATE TABLE mmorpg.clans (
	clan_id SERIAL PRIMARY KEY,
	clan_name VARCHAR(32) NOT NULL,
	clan_description TEXT NOT NULL
);

-- Предметы
CREATE TABLE mmorpg.items (
	item_id SERIAL PRIMARY KEY,
	item_name VARCHAR(32) NOT NULL,
	item_type VARCHAR(32) NOT NULL,
	item_level SMALLINT NOT NULL,
	price INT NOT NULL
);

-- Персонажи
CREATE TABLE mmorpg.characters (
	character_id SERIAL PRIMARY KEY,
	character_name VARCHAR(32) NOT NULL,
	race INT REFERENCES mmorpg.races (race_id),
	guild INT REFERENCES mmorpg.guilds (guild_id),
	character_level SMALLINT NOT NULL,
	health SMALLINT NOT NULL,
	damage SMALLINT NOT NULL,
	is_playable BOOLEAN NOT NULL,
	is_alive BOOLEAN NOT NULL,
	death_count INT NOT NULL,
	kill_count INT NOT NULL
);

-- Игроки
CREATE TABLE mmorpg.players (
	player_id SERIAL PRIMARY KEY,
	username VARCHAR(32) NOT NULL,
	registration_date TIMESTAMPTZ NOT NULL,
	last_session TIMESTAMPTZ NOT NULL,
	game_character INT REFERENCES mmorpg.characters (character_id),
	clan INT REFERENCES mmorpg.clans (clan_id),
	is_banned BOOLEAN NOT NULL,
	is_online BOOLEAN NOT NULL
);

-- Мобы
CREATE TABLE mmorpg.mobs (
	mob_id SERIAL PRIMARY KEY,
	mob_name VARCHAR(32) NOT NULL,
	mob_level SMALLINT NOT NULL,
	money_reward INT NOT NULL
);

-- Локации
CREATE TABLE mmorpg.locations (
	location_id SERIAL PRIMARY KEY,
	location_name VARCHAR(32) NOT NULL,
	description TEXT NOT NULL,
	effect INT REFERENCES mmorpg.effects (effect_id)
);

-- Боссы
CREATE TABLE mmorpg.bosses (
	boss_id SERIAL PRIMARY KEY,
	boss_name VARCHAR(32) NOT NULL,
	description TEXT NOT NULL,
	health SMALLINT NOT NULL,
	damage SMALLINT NOT NULL,
	money_reward INT NOT NULL,
	effect INT REFERENCES mmorpg.effects (effect_id),
	boss_location INT REFERENCES mmorpg.locations (location_id)
);

-- Сражение с игроком
CREATE TABLE mmorpg.player_fight (
	player_fight_id SERIAL PRIMARY KEY,
	player_1 INT REFERENCES mmorpg.players (player_id),
	player_2 INT REFERENCES mmorpg.players (player_id),
	player_1_health SMALLINT NOT NULL,
	player_1_damage SMALLINT NOT NULL,
	player_2_health SMALLINT NOT NULL,
	player_2_damage SMALLINT NOT NULL,
	fight_start TIMESTAMPTZ NOT NULL,
	fight_finish TIMESTAMPTZ NOT NULL
);

-- Сражение с мобом
CREATE TABLE mmorpg.mob_fight (
	mob_fight_id SERIAL PRIMARY KEY,
	mob INT REFERENCES mmorpg.mobs (mob_id) ,
	player INT REFERENCES mmorpg.players (player_id),
	player_health SMALLINT NOT NULL,
	player_damage SMALLINT NOT NULL,
	mob_health SMALLINT NOT NULL,
	mob_damage SMALLINT NOT NULL,
	fight_start TIMESTAMPTZ NOT NULL,
	fight_finish TIMESTAMPTZ NOT NULL
);

-- Сражение с боссом
CREATE TABLE mmorpg.boss_fight (
	boss_fight_id SERIAL PRIMARY KEY,
	boss INT REFERENCES mmorpg.bosses (boss_id),
	player INT REFERENCES mmorpg.players (player_id),
	player_health SMALLINT NOT NULL,
	player_damage SMALLINT NOT NULL,
	boss_health SMALLINT NOT NULL,
	boss_damage SMALLINT NOT NULL,
	fight_start TIMESTAMPTZ NOT NULL,
	fight_finish TIMESTAMPTZ NOT NULL
);

-- Торговля
CREATE TABLE mmorpg.trade (
	trade_id SERIAL PRIMARY KEY,
	trader INT REFERENCES mmorpg.players (player_id),
	buyer INT REFERENCES mmorpg.players (player_id),
	item INT REFERENCES mmorpg.items (item_id),
	items_count INT NOT NULL,
	item_price INT NOT NULL,
	trade_time TIMESTAMPTZ NOT NULL
);

-- Повышение уровня
CREATE TABLE mmorpg.level_ups (
	level_up_id SERIAL PRIMARY KEY,
	character_id INT REFERENCES mmorpg.characters (character_id),
	previous_level SMALLINT NOT NULL,
	new_level SMALLINT NOT NULL,
	level_up_time TIMESTAMPTZ NOT NULL
);

-- Постройки
CREATE TABLE mmorpg.buildings (
	building_id SERIAL PRIMARY KEY,
	building_name VARCHAR(32) NOT NULL,
	building_description TEXT NOT NULL,
	building_level SMALLINT NOT NULL,
	builder INT REFERENCES mmorpg.players (player_id),
	building_owner INT REFERENCES mmorpg.players (player_id),
	price INT NOT NULL,
	build_time TIMESTAMPTZ NOT NULL,
	own_time TIMESTAMPTZ NOT NULL,
	effect INT REFERENCES mmorpg.effects (effect_id)
);

-- Квесты
CREATE TABLE mmorpg.quests (
	quest_id SERIAL PRIMARY KEY,
	quest_name VARCHAR(32) NOT NULL,
	quest_description TEXT NOT NULL,
	quest_location INT REFERENCES mmorpg.locations (location_id),
	money_reward INT NOT NULL
);

-- Выпадение предметов с мобов
CREATE TABLE mmorpg.mob_drops (
	PRIMARY KEY (mob_id, item_id),
	mob_id INT REFERENCES mmorpg.mobs (mob_id),
	item_id INT REFERENCES mmorpg.items (item_id),
	drop_chance DECIMAL(5,4) NOT NULL
);

-- Выпадение предметов с боссов
CREATE TABLE mmorpg.boss_drops (
	PRIMARY KEY (boss_id, item_id),
	boss_id INT REFERENCES mmorpg.bosses (boss_id),
	item_id INT REFERENCES mmorpg.items (item_id),
	drop_chance DECIMAL(5,4) NOT NULL
);

-- Награды за квесты
CREATE TABLE mmorpg.quest_item_rewards (
	PRIMARY KEY (quest_id, item_id),
	quest_id INT REFERENCES mmorpg.quests (quest_id),
	item_id INT REFERENCES mmorpg.items (item_id)
);
