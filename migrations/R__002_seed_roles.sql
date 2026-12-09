-- RBAC roles; a removed row stays in the database until a V migration deletes it
INSERT INTO auth.roles (code, name)
VALUES
    ('admin', 'Administrator'),
    ('read-only', 'Read Only'),
    ('demo-user', 'Demo User')
ON CONFLICT (code) DO UPDATE SET name = excluded.name;
