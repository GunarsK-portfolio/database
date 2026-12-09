-- Drop OAuth sign-in; SET NOT NULL fails while an OAuth-only user exists
DROP TABLE auth.oauth_accounts;

ALTER TABLE auth.users
ALTER COLUMN password_hash SET NOT NULL;

COMMENT ON COLUMN auth.users.password_hash IS 'Bcrypt hashed password';
