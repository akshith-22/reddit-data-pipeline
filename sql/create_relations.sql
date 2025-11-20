
-- Add unique constraints
ALTER TABLE authors ADD CONSTRAINT unique_author UNIQUE(name);
ALTER TABLE subreddits ADD CONSTRAINT unique_subreddit UNIQUE(name);
ALTER TABLE subreddits ADD CONSTRAINT unique_subreddit_displayname UNIQUE(display_name);


-- Add foreign keys
ALTER TABLE submissions
    ADD CONSTRAINT fk_submissions_author FOREIGN KEY (author) REFERENCES authors(name);

ALTER TABLE submissions
    ADD CONSTRAINT fk_submissions_subreddit FOREIGN KEY (subreddit_id) REFERENCES subreddits(name);

ALTER TABLE comments
    ADD CONSTRAINT fk_comments_author FOREIGN KEY (author) REFERENCES authors(name);

ALTER TABLE comments
    ADD CONSTRAINT fk_comments_subreddit FOREIGN KEY (subreddit_id) REFERENCES subreddits(name);

ALTER TABLE comments
    ADD CONSTRAINT fk_comments_link FOREIGN KEY (subreddit) REFERENCES subreddits(display_name);


