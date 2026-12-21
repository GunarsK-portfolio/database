-- A certification saved without a credential ID holds '', which the unique column takes only once; NULL is the missing ID
UPDATE portfolio.certifications
SET credential_id = NULL
WHERE credential_id = '';
