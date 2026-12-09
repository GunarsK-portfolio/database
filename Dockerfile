# Release image: Flyway with migrations/ baked in
FROM flyway/flyway:13@sha256:9d5a0f832e80523102ab5a3ff8add9cdf8d7025de771bc5e573609af74ffbed7

# Security update - CACHE_BUST is set by the release workflow to force a fresh apt upgrade
USER root
ARG CACHE_BUST
RUN apt-get update && \
    apt-get upgrade -y --no-install-recommends --with-new-pkgs && \
    rm -rf /var/lib/apt/lists/*

# PostgreSQL is the only target; the other drivers and their plugins are attack surface
RUN find /flyway/drivers -name '*.jar' ! -name 'postgresql-*.jar' -delete && \
    find /flyway/lib -name 'flyway-database-*.jar' ! -name 'flyway-database-postgresql-*.jar' -delete && \
    find /flyway/lib \( -name 'flyway-nc-*.jar' -o -name 'flyway-gcp-*.jar' -o -name 'flyway-sqlserver-*.jar' -o -name 'flyway-mysql-*.jar' -o -name 'flyway-singlestore-*.jar' -o -name 'flyway-firebird-*.jar' \) -delete

COPY migrations /flyway/sql
ENV FLYWAY_LOCATIONS=filesystem:/flyway/sql

# Unprivileged account from the Ubuntu base image
USER ubuntu
