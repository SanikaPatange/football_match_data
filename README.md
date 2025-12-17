# football_match_data
This project focuses on building a structured SQL database to store and analyze football match statistics. It demonstrates how relational tables can be designed to capture essential details about teams, players, matches, and goals.
project provides a practical example of how football data can be organized and queried to uncover meaningful insights such as match outcomes, player performance, and team comparisons.

📊 Showcase the use of SQL in sports analytics
🏟️ Design normalized tables for clubs, players, matches, and goals
📂 Insert sample data to simulate real-world football scenarios
🔍 Use SQL queries to explore match results, top scorers, and team performance
🎓 Serve as a learning resource for applying SQL to sports data

📂 The dataset used in this project is synthetic and created for demonstration purposes. It consists of four interconnected tables: Teams, Players, Matches, and Goals. 
The Teams table stores information about football clubs, including their names and cities. The Players table contains details about individual players, such as their names, positions, and associated teams.

🗃️ Columns : From the Teams table, the key columns are team_id, team_name, and city. The Players table contributes player_id, player_name, team_id, and position. 
The Matches table provides match_id, home_team_id, away_team_id, match_date, home_score, and away_score. Finally, the Goals table includes goal_id, match_id, player_id, and minute_scored.

Queries are used to retrieve match results by joining the Matches and Teams tables, allowing users to see which teams played, the scores, and the dates of matches. Another set of queries focuses on identifying top scorers by counting goals per player and ranking them by performance. Additional queries can compare team performance in home versus away matches, calculate goal differences, or list players who contributed to specific matches.
These explorations demonstrate how SQL can transform raw football data into actionable insights.
