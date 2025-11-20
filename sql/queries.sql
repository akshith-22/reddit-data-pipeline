

-- Query 1: number of comments by user 'xymemez'
CREATE TABLE query1 AS
SELECT COUNT(*) AS "count of comments"
FROM comments
WHERE author = 'xymemez';

-- Query 2: total subreddits for each subreddit type
CREATE TABLE query2 AS
SELECT subreddit_type AS "subreddit type",
       COUNT(*) AS "subreddit count"
FROM subreddits
GROUP BY subreddit_type;

-- Query 3: top 10 subreddits by number of comments + avg score
CREATE TABLE query3 AS
SELECT c.subreddit_id AS name,
       COUNT(*) AS "comments count",
       ROUND(AVG(c.score)::numeric, 2) AS "average score"
FROM comments c
GROUP BY c.subreddit_id
ORDER BY COUNT(*) DESC
LIMIT 10;

-- Query 4: users with >1,000,000 average karma
CREATE TABLE query4 AS
SELECT name,
       link_karma AS "link karma",
       comment_karma AS "comment karma",
       CASE WHEN link_karma >= comment_karma THEN 1 ELSE 0 END AS label
FROM authors
WHERE (link_karma + comment_karma)/2 > 1000000
ORDER BY (link_karma + comment_karma)/2 DESC, name ASC;

-- Query 5: count of comments in subreddit types for user '[deleted_user]'
INSERT INTO subreddits (id, display_name, name, subreddit_type)
VALUES ('deleted_subreddit', 'deleted_subreddit', 'deleted_subreddit', 'unknown')
ON CONFLICT DO NOTHING;
CREATE TABLE query5 AS
SELECT s.subreddit_type AS "sr type",
       COUNT(*) AS "comments num"
FROM comments c
JOIN subreddits s ON c.subreddit_id = s.id
WHERE c.author = '[deleted_user]'
GROUP BY s.subreddit_type;

select * from query5;


