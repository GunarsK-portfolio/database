-- Add the profile's specialty and interests; drop the uploaded resume, which was the only stored document
ALTER TABLE portfolio.profile ADD COLUMN specialty VARCHAR(200);
ALTER TABLE portfolio.profile ADD COLUMN interests VARCHAR(200);

ALTER TABLE portfolio.profile DROP COLUMN resume_file_id;

-- files-api no longer resolves the document type, so its rows could never be deleted
DELETE FROM storage.files
WHERE file_type = 'document';

COMMENT ON COLUMN portfolio.profile.specialty IS 'What the owner is best at';
COMMENT ON COLUMN portfolio.profile.interests IS 'What the owner does besides work';

COMMENT ON TABLE storage.files IS 'S3 storage for uploaded images';
COMMENT ON COLUMN storage.files.mime_type IS 'MIME type (e.g., image/png, image/webp)';
COMMENT ON COLUMN storage.files.file_type IS 'Upload category: portfolio-image or miniature-image';
