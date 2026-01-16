create database football_match;
use football_match;
-- =========================================
-- 1. RESULTS TABLE
-- =========================================
CREATE TABLE results (
    match_id INT PRIMARY KEY,
    date DATE NOT NULL,
    home_team VARCHAR(50) NOT NULL,
    away_team VARCHAR(50) NOT NULL,
    home_score INT NOT NULL,
    away_score INT NOT NULL,
    tournament VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    country VARCHAR(50),
    neutral BOOLEAN
);

-- =========================================
-- 2. GOALSCORERS TABLE
-- =========================================
CREATE TABLE goalscorers (
    goal_id INT PRIMARY KEY,
    match_id INT NOT NULL,
    scorer VARCHAR(50) NOT NULL,
    team VARCHAR(50) NOT NULL,
    minute INT,
    penalty BOOLEAN DEFAULT FALSE,
    own_goal BOOLEAN DEFAULT FALSE
);

-- =========================================
-- 3. SHOOTOUTS TABLE
-- =========================================
CREATE TABLE shootouts (
    shootout_id INT PRIMARY KEY,
    match_id INT NOT NULL,
    winner VARCHAR(50) NOT NULL,
    first_shooter VARCHAR(50),
    home_team_penalties INT,
    away_team_penalties INT
);

-- =========================================
-- 4. FORMER_NAMES TABLE
-- =========================================
CREATE TABLE former_names (
    country VARCHAR(50) NOT NULL,
    name VARCHAR(50) NOT NULL,
    from_year INT NOT NULL,
    to_year INT NOT NULL
);


-- SELECT & FILTERING (Basic)
select * from former_names;
select * from goalscorers;
select * from results;
select * from shootouts;

-- 1)List all matches where the home team is 'Germany'.
select * from results
where home_team = "germany";

-- 2)Find all matches played in the year 2010.
select * from former_names
where from_year = "2010";

-- 3)Display matches where the total goals scored (home + away) is greater than 3.
select *,(home_score + away_score) as total_score 
from results
where home_score + away_score > "3";

-- AGGREGATION (Basic → Intermediate)

-- 1)Count the total number of matches played in the dataset.
select count(match_id) as total_match 
from results;

-- 2)Calculate the average number of goals scored per match.
select *,avg(home_score + away_score) as avg_score from results
group by match_id;

-- 3)Find the top 5 teams by total goals scored (home + away combined).
select *,(home_score + away_score) as total_score 
from results
order by total_score desc
limit 5;

-- JOINs (Intermediate → Advanced)

-- 1)List all goals with match date and tournament information (join goalscorers & results).
select * from goalscorers;
select * from results;
select g.goal_id,g.scorer,r.date,r.tournament 
from goalscorers g
join results r on g.match_id = r.match_id;

-- 2)Find matches where a team won via shootout, showing the first shooter and penalties scored.
select * from shootouts;

-- 3)Map historical team names to modern names in matches (join former_names & results).
select * from former_names;
select * from results;
select f.name,r.home_team 
from former_names f 
join results r on f.country = r.country;

-- WINDOW FUNCTIONS (Advanced)

-- 1)Rank the top 10 goal scorers of all time.
select *,
rank() over (order by (home_score + away_score) desc) as rank_score 
from results;

-- 2)Calculate cumulative goals per player across tournaments.
select * from former_names;
select * from goalscorers;
select * from results;
select * from shootouts;
-- 3)Compute running total of matches played per year.
select count(match_id) as count_match,date from results
group by year(date); 
-- CTEs (Advanced)

-- 1)List top 5 teams with most goals per tournament using a CTE.
with top_goals as (
select date,(home_score + away_score) as total_score 
from results 
order by total_score desc 
limit 5
)
select * from top_goals;

-- 3)Prepare a dataset combining matches, winner, and shootout info for dashboard use.
select * from shootouts;
-- DATE FUNCTIONS (Basic → Intermediate)

-- 1)Count the number of matches per year.
select count(match_id),date from results group by date;
-- 2)List all matches in June 2010.
select match_id,date
from results 
where month(date)=06 and year(date)=2010;

-- 3)Group matches by month and find total goals per month.
select (home_score + away_score) as total_score,date from results
group by date;
-- ADVANCED ANALYTICS / EXPERT (Advanced → Expert)

-- 1)Identify players who scored in consecutive matches across tournaments.
select * from former_names;
select * from goalscorers;
select * from results;
select * from shootouts;
select r.date,r.tournament,g.scorer,(home_score + away_score) as total_score,
lag(r.date,1,0) over (order by (home_score + away_score) desc)  as prev_total_score 
from goalscorers g 
join results r on g.match_id = r.match_id;

-- 2)Find the team with the longest winning streak in World Cup matches.
select s.winner,r.tournament 
from shootouts s
 join results r on s.match_id = r.match_id;
 




