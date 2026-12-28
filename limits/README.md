# Memory and CPU limits

## The problem
Without limits, one container can use all the memory and CPU, so the other containers can slow down or crash.

## What I did
I ran two containers that always want more than their limit:

| Container | Limit | What happened |
|---|---|---|
| `hungry` | 100 MB memory | `Exited (137)`, OOMKilled: true |
| `slow` | 0.5 CPU | used 50.10% CPU, STATUS: Up |

## Why they are different
- CPU: when it runs out, the app gets slower because it waits for its turn. 
- Memory: when it runs out, there's nowhere to put the data , so Linux kills it.

## Run it
```
docker compose up -d
docker stats --no-stream limits-web-1
docker compose down
```
The memory limit shows 100MiB.
