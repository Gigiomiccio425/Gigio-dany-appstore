#!/bin/bash
# Runs once when the MariaDB data directory is empty.
set -e
mariadb -uroot -p"$MARIADB_ROOT_PASSWORD" <<SQL
CREATE DATABASE IF NOT EXISTS luckperms   CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS libertybans CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS survival    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS network     CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
GRANT ALL PRIVILEGES ON luckperms.*   TO '$MARIADB_USER'@'%';
GRANT ALL PRIVILEGES ON libertybans.* TO '$MARIADB_USER'@'%';
GRANT ALL PRIVILEGES ON survival.*    TO '$MARIADB_USER'@'%';
GRANT ALL PRIVILEGES ON network.*     TO '$MARIADB_USER'@'%';
FLUSH PRIVILEGES;
SQL
