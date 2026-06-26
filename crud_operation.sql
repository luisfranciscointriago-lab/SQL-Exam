-- CRUD operations

-- show all users
SELECT * FROM users;

-- show all posts
SELECT * FROM posts;

-- show all comments
SELECT * FROM comments;

-- show all likes
SELECT * FROM likes;

-- show all followers
SELECT * FROM followers;

-- show posts with authors
SELECT 
  posts.post_id,
  users.username,
  posts.content,
  posts.created_at
FROM posts
JOIN users ON posts.user_id = users.user_id;

-- Show followers
SELECT 
  follower.username AS follower,
  following_user.username AS following_user
FROM followers
JOIN users AS follower 
  ON followers.follower_id = follower.user_id
JOIN users AS following_user 
  ON followers.following_id = following_user.user_id;

-- show number of likes per posts
SELECT 
  posts.post_id,
  posts.content,
  COUNT(likes.like_id) AS total_likes
FROM posts
LEFT JOIN likes ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content;

-- show a user with id 1's feed (posts of following)
SELECT 
  posts.post_id,
  users.username,
  posts.content,
  posts.created_at
FROM posts
JOIN users ON posts.user_id = users.user_id
JOIN followers ON followers.following_id = posts.user_id
WHERE followers.follower_id = 1
ORDER BY posts.created_at DESC;

-- update a users bio
UPDATE users
SET bio = 'Updated bio for testing.'
WHERE user_id = 1;

-- update a posts content
UPDATE posts
SET content = 'This post was updated.'
WHERE post_id = 1;

-- delete example

INSERT INTO comments (post_id, user_id, content)
VALUES (1, 4, 'Temporary comment');

SELECT * FROM comments
WHERE content = 'Temporary comment';

DELETE FROM comments
WHERE comments.id = 6;

SELECT * FROM comments
WHERE content = 'Temporary comment';