
COPY authors FROM './data/authors.csv' DELIMITER ',' CSV HEADER;
COPY subreddits FROM './data/subreddits.csv' DELIMITER ',' CSV HEADER;
COPY submissions FROM './data/submissions.csv' DELIMITER ',' CSV HEADER;
COPY comments FROM './data/comments.csv' DELIMITER ',' CSV HEADER;
