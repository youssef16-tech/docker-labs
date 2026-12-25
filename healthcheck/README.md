# healthcheck

A small lab: Docker checks if my nginx page really works, not only if the container is on.

## What the test does
Every 10 seconds, Docker runs `wget` inside the container to check that the page opens. It throws the page away, because it only wants to know if it worked.
## What I did
 1. Started the container → `docker ps` showed Up (healthy)
 2. Deleted `index.html` → after about 30 seconds (interval * retries) it showed Up (unhealthy)

## Why
 - It was still `Up` because the nginx process was still running
 - It was `unhealthy` because the test line failed, container was running but it's not doing its job

## What I learned
A healthcheck only observes. It does not restart or repair.
