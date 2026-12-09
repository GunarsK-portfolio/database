-- Delete the RPG-era roles and resources; their role_scopes and user_roles rows cascade
DELETE FROM auth.roles
WHERE code IN ('rpg-admin', 'rpg-gm', 'rpg-player');

DELETE FROM auth.resources
WHERE code IN ('classifiers', 'heroes', 'campaigns');
