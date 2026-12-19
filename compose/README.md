# compose
Two containers: Postgres (the database) and Adminer (a website to look inside it).

## How to run
1. cp .env.example .env                  (make a copy of the form)
2. nano .env             (change "change-me" to your password)
3. docker compose up -d, then open localhost:8084

## Stop
docker compose down (the data stays, because container deleted but the data still in the volume)

## What I learned
- ports: port on my machine : where web listens inside the container
- without ports, web is still running, but my browser can't reach it
- Old commits stay public: anyone can read a leaked password there, even without signing in
- Changing .env is not enough: Postgres reads it only on the first start, then uses the password saved in the volume

