-- sample data

-- users
INSERT INTO users (username, email, full_name, bio) VALUES
('user_one', 'userone@email.com', 'User One', 'First test user'),
('user_two', 'usertwo@email.com', 'User Two', 'Second test user'),
('user_three', 'userthree@email.com', 'User Three', 'Third test user'),
('user_four', 'userfour@email.com', 'User Four', 'Fourth test user');

-- posts
INSERT INTO posts (user_id, content) VALUES
(1, 'This is my first post.'),
(1, 'I am testing the database system.'),
(2, 'Today I am learning SQL.'),
(3, 'This is a post from another user.'),
(4, 'Small social network database example.');

-- comments
INSERT INTO comments (post_id, user_id, content) VALUES
(1, 2, 'Nice post.'),
(1, 3, 'Good example.'),
(2, 4, 'This is useful.'),
(3, 1, 'I am learning it too.'),
(5, 2, 'Interesting project.');

-- likes
INSERT INTO likes (post_id, user_id) VALUES
(1, 2),
(1, 3),
(2, 3),
(3, 1),
(3, 4),
(4, 1),
(5, 2);

-- followers
INSERT INTO followers (follower_id, following_id) VALUES
(1, 2),
(1, 3),
(2, 1),
(3, 1),
(4, 2);