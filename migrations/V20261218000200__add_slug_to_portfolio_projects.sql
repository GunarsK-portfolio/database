-- Add a unique slug to portfolio projects, the address of /projects/<slug>; existing rows get theirs from the title
ALTER TABLE portfolio.portfolio_projects ADD COLUMN slug VARCHAR(100);

UPDATE portfolio.portfolio_projects
SET slug = TRIM(BOTH '-' FROM LEFT(REGEXP_REPLACE(LOWER(title), '[^a-z0-9]+', '-', 'g'), 100));

ALTER TABLE portfolio.portfolio_projects ALTER COLUMN slug SET NOT NULL;

ALTER TABLE portfolio.portfolio_projects
ADD CONSTRAINT unique_portfolio_project_slug UNIQUE (slug);

ALTER TABLE portfolio.portfolio_projects
ADD CONSTRAINT chk_portfolio_projects_slug
CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$');

COMMENT ON COLUMN portfolio.portfolio_projects.slug IS 'Address of the project page: lower-case letters and digits in hyphen-separated words';
COMMENT ON CONSTRAINT unique_portfolio_project_slug ON portfolio.portfolio_projects IS 'Ensures portfolio project slugs are unique';
