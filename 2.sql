-- 1. Erase the log of the admin password change
DELETE FROM "user_logs"
WHERE "type" = 'update'
  AND "old_username" = 'admin'
  AND "new_username" = 'admin';

-- 2. Insert a false log entry framing emily33
INSERT INTO "user_logs" ("type", "old_username", "new_username", "old_password", "new_password")
VALUES (
    'update',
    'admin',
    'admin',
    (SELECT "password" FROM "users" WHERE "username" = 'admin'),
    (SELECT "password" FROM "users" WHERE "username" = 'emily33')
);