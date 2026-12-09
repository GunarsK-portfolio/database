-- Delete the svc-auth service account; its user_roles, verification_tokens and oauth_accounts rows cascade
DELETE FROM auth.users
WHERE username = 'svc-auth';
