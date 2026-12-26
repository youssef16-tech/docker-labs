# Non-root user

**Problem:** my first Dockerfile had no `USER` line, so the container
ran as root. That is bad because if the application is hacked the hacker is gonna use it as root.

**Fix:** I made a user called `ali` and added `USER ali`, so the
container runs as ali.

**Surprise:** root in the container made `from-root.txt` in my folder,
and I couldn't write to it. The one trying to write was moussa,
but the owner was root.

## Run it

```sh
docker build -t whoami-ali .
docker run --rm whoami-ali
```

It prints `uid=1000(ali)`, not `uid=0(root)`.
