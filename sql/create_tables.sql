
-- Authors table
CREATE TABLE authors (
    id TEXT PRIMARY KEY,
    retrieved_on INTEGER,
    name TEXT,
    created_utc INTEGER,
    link_karma INTEGER,
    comment_karma INTEGER,
    profile_img TEXT,
    profile_color TEXT,
    profile_over_18 TEXT -- Because sample data uses 'True'/'False' as TEXT
);

-- Subreddits table (use 'over18' as in CSV not 'over_18')
CREATE TABLE subreddits (
    banner_background_image TEXT,
    created_utc INTEGER,
    description TEXT,
    display_name TEXT,
    header_img TEXT,
    hide_ads TEXT,         -- 'True'/'False' as TEXT in CSV
    id TEXT PRIMARY KEY,
    over18 TEXT,           -- Fix: match CSV column exactly
    public_description TEXT,
    retrieved_utc INTEGER,
    name TEXT,
    subreddit_type TEXT,
    subscribers INTEGER,
    title TEXT,
    whitelist_status TEXT
);

-- Submissions table
CREATE TABLE submissions (
    downs INTEGER,
    url TEXT,
    id TEXT PRIMARY KEY,
    edited TEXT,           -- 'True'/'False' as TEXT in CSV
    num_reports TEXT,      -- Empty string sometimes in CSV, so TEXT
    created_utc INTEGER,
    name TEXT,
    title TEXT,
    author TEXT,
    permalink TEXT,
    num_comments INTEGER,
    likes TEXT,            -- Empty string sometimes in CSV
    subreddit_id TEXT,
    ups INTEGER
);

-- Comments table
CREATE TABLE comments (
    distinguished TEXT,
    downs INTEGER,
    created_utc INTEGER,
    controversiality INTEGER,
    edited TEXT,           -- 'True'/'False' as TEXT in CSV
    gilded INTEGER,
    author_flair_css_class TEXT,
    id TEXT PRIMARY KEY,
    author TEXT,
    retrieved_on INTEGER,
    score_hidden TEXT,     -- 'True'/'False' as TEXT
    subreddit_id TEXT,
    score INTEGER,
    name TEXT,
    author_flair_text TEXT,
    link_id TEXT,
    archived TEXT,         -- 'True'/'False' as TEXT
    ups INTEGER,
    parent_id TEXT,
    subreddit TEXT,
    body TEXT
);




