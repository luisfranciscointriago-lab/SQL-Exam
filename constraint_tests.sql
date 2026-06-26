-- these queries should fail and were only written to show constraints

-- duplicate usersname (only fails if sample data was executed)
INSERT INTO users (username, email, full_name, bio)
VALUES ('user_one', 'other@email.com', 'Other User', 'Testing duplicate username');

-- duplicate like (only fails if sample data was executed)
INSERT INTO likes (post_id, user_id)
VALUES (1, 2);

-- user following themselves
INSERT INTO followers (follower_id, following_id)
VALUES (1, 1);