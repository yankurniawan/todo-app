# The to-do application

This is the sample application from Docker's
[getting-started](https://github.com/docker/getting-started) tutorial,
taken from commit 2fc666a on 25 December 2026.

It is used in the book *AWS CloudFormation - The Easy Way*.

Changes from the original:

- Only the `src` folder of the application is included.
- `package.json` uses newer versions of the packages, and npm instead of Yarn.
- `Dockerfile` and `.dockerignore` are new.
- `src/persistence/sqlite.js` uses `node:sqlite`, which is part of Node.js,
  instead of the `sqlite3` package.
- `src/persistence/mysql.js` reads `MYSQL_SSL` to encrypt the connection to the
  database, and `MYSQL_CREATE_TABLE` to leave out the creation of the table.
  It also logs the database user that it signs in with.
- `src/persistence/mysql-common.js` is new. It checks the certificate of the
  server with the package `aws-ssl-profiles`.
- `src/setup-database.js` is new. It creates the database user in Appendix E.

The tutorial is licensed under the Apache License 2.0 (see `LICENSE`).
The application's own `package.json` names the MIT License.
