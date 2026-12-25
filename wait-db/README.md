# wait-db

A small lab: the web page waits until the database is ready.

## Services
- `db` → Postgres database
- `web` → adminer

## Who waits for who
`web` waits for `db`, because Adminer needs Postgres to log in and show the data.
The line that makes it wait is `condition: service_healthy`.

## What I saw
`db` was `Up 15 seconds` and `web` was `Up 10 seconds`, because `web` was waiting until `db` became healthy.
