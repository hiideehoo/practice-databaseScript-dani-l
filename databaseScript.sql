START TRANSACTION;

DROP TABLE IF EXISTS posts, users, comments;

CREATE TABLE users (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NULL DEFAULT 'N/A',
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
     id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
     user_id INT NOT NULL  REFERENCES users(id),
     title VARCHAR(100) NOT NULL,
     content TEXT NOT NULL,
     created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE comments (
	user_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    user VARCHAR(50) NOT NULL REFERENCES users(username),
	content TEXT NOT NULL,
	created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, password) VALUES
    ('alice', 'alice@test.com', 'password123'),
    ('bob', 'bob@test.com', 'password456'),
    ('charlie', 'charlie@test.com', 'password789');

INSERT INTO posts (user_id, title, content) VALUES
     (1, 'First Post', 'This is the content of the first post'),
    (2, 'Second Post', 'This is the content of the second post'),
    (3, 'Third Post', 'This is the content of the third post'),
    (4, 'Fourth Post', 'This is the content of the fourth post'),
    (5, 'Fifth Post', 'This is the content of the fifth post');
    
INSERT INTO comments (user_id, user, content) VALUES
	(1, 'alice', 'This is my comment to a post'),
    (2, 'bob', 'This is my comment to a post'),
    (3, 'charlie', 'This is my comment to a post');
    
SELECT * FROM posts, users, comments ORDER BY title;

COMMIT;

