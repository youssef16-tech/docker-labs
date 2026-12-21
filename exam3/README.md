# exam3

My Docker Stage 3 exam lab: docker compose and adminer page.

## compose.yaml
- `db` → postgres database service
- `web` → Adminer, a web page to look inside the database
- `ports: "8086:8080"` → 8086 is the port on my machine & 8080 is adminer's port inside the container
- `volumes: pgdata` → the volume name keeps Postgres's data even when the container is deleted

## What I learned
Compose puts the folder's name you run it from as the project in front of everything, so the volume became exam3_pgdata.

`test` is a throwaway password, only for this lab.
