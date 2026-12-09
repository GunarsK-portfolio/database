-- RBAC resources; a removed row stays in the database until a V migration deletes it
INSERT INTO auth.resources (code, name)
VALUES
    ('profile', 'Profile'),
    ('skills', 'Skills'),
    ('experience', 'Experience'),
    ('certifications', 'Certifications'),
    ('projects', 'Projects'),
    ('miniatures', 'Miniatures'),
    ('messages', 'Contact Messages'),
    ('recipients', 'Message Recipients'),
    ('files', 'Files'),
    ('users', 'Users')
ON CONFLICT (code) DO UPDATE SET name = excluded.name;
