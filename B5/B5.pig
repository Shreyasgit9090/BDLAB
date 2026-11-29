DEFINE CSVLoader org.apache.pig.piggybank.storage.CSVExcelStorage(',', 'YES_MULTILINE', 'NOCHANGE', 'SKIP_INPUT_HEADER');

athletes = LOAD 'B5.athletes' USING CSVLoader AS (athlete_url:chararray, athlete_full_name:chararray, games_participations:int, first_game:chararray, athlete_year_birth:float, athlete_medals:chararray, bio:chararray);
hosts = LOAD 'B5.hosts' USING CSVLoader AS (game_slug:chararray, game_end_date:chararray, game_start_date:chararray, game_location:chararray, game_name:chararray, game_season:chararray, game_year:int);

tokyo_athletes = FILTER athletes BY first_game == 'Tokyo 2020';
tokyo_names = FOREACH tokyo_athletes GENERATE athlete_full_name, first_game;
DUMP tokyo_names;

games_in_china = FILTER hosts BY game_location == 'China';
DUMP games_in_china;

by_season = GROUP hosts BY game_season;
season_count = FOREACH by_season GENERATE group AS game_season, COUNT(hosts) AS num_games;
DUMP season_count;

games_after_2000 = FILTER hosts BY game_year > 2000;
DUMP games_after_2000;
