# docker-labs

Hands-on Docker labs I build while learning DevOps, one small lab per concept, all run on my Arch Linux machine.

## Labs

| Lab | What it shows |
|-----|---------------|
| [site-image](site-image/) | Packs a static `index.html` into an `nginx:alpine` image, so the page lives inside the image instead of a mounted folder |
| [layer-order](layer-order/) | Same 3 Dockerfile lines in two orders; after editing the script, A rebuilds in **5.5s** and B in **0.6s** because `RUN apk add curl` stays cached |
| [exam2](exam2/) | An alpine image with a `sh` script that counts the lines of `/data/notes.txt`, read through a read-only `-v` mount |
| [wait-db](wait-db/) | `web` waits for `db` until `db` is healthy |
| [healthcheck](healthcheck/) | When the page is deleted, the container is still running but it becomes `unhealthy` |
| [compose](compose/) | One file starts 2 containers with one command: Postgres keeps the data and Adminer shows it in the browser |
| [break-it](break-it/) | I fixed 3 bugs: the script had no execute permission, it asked for bash but alpine only has sh, and the mount needed a full path |
| [conflict-lab](conflict-lab/) | A merge conflict happens when two branches change the same lines to different values; I fixed it by choosing the right value, then `git add` and `git commit` |
| [exam3](exam3/) | I wrote this Compose file for my Stage 3 exam; the volume `pgdata` became `exam3_pgdata` because Compose puts the folder name in front |
| [dockerignore](dockerignore/) | Keeps files I don't want, like `.env`, out of the image, so they never reach Docker Hub |
| [non-root_user](non-root_user/) | Without `USER` the container runs as root, so I added `USER ali` to make it safer |
| [multistage](multistage/) | I used two stages so the compiler doesn't ship, and the image went from 428 MB to 16.7 MB |
| [limits](limits/) | A container over its memory limit gets killed, but over its CPU limit it only gets slower. |
| [image-scan](image-scan/) | I scanned `nginx:alpine` with trivy and went from 23 HIGH holes to 0 by upgrading its packages |
| [reverse-proxy](reverse-proxy/) | nginx is the only door to `app`: it handles HTTPS and sends every `http://` visitor to `https://` |
| [under-the-hood](under-the-hood/) | a script that proves a container is just a process, using namespaces, cgroups and OverlayFS |

## How to run a lab

**site-image** (web page on port 8083):

```sh
cd site-image
docker build -t mysite .
docker run -d --name site -p 8083:80 mysite
curl localhost:8083
```

**layer-order** (compare build times):

```sh
cd layer-order
docker build -f Dockerfile.a -t order-a .
docker build -f Dockerfile.b -t order-b .
# edit count404.sh, then build both again and compare the times
```

**exam2** (count lines through a mount):

```sh
cd exam2
docker build -t exam2 .
docker run --rm -v "$PWD/data:/data:ro" exam2
# prints: lines: 5
```

## What I learned

- **Build context:** the `.` in `docker build .` is the folder Docker receives. `COPY` can only use files inside it.
- **Layer cache:** changing one layer rebuilds every layer after it, so rarely-changing steps go first and often-edited files go last.
- **Image vs mount:** `COPY` freezes a copy of a file into the image (it needs a rebuild to update), while `-v` is a live window to a folder on the host.
- **Rebuild:** the image holds its own copy of my code. After I change a file I must build again, and if `COPY` says `CACHED`, my change didn't go in.
- **Volumes:** my rows are saved in a named volume, outside the container. `docker compose down` keeps them, and `down -v` destroys them.
- **502:** if nginx shows a 502, the proxy is alive, because it sent the response. So I check the container behind it first.
