# image-scan

## The problem
An image can have known security holes even if I never change it, because after it is built people find new holes in its packages.

## What I did
I scanned `nginx:alpine` with Trivy (HIGH and CRITICAL only), added `RUN apk upgrade --no-cache`, and scanned again.

| Image | HIGH | CRITICAL |
|---|---|---|
| nginx:alpine | 23 | 0 |
| nginx-fixed | 0 | 0 |

## The trap
If I build again next month, `RUN apk upgrade` will be cached, because Docker only checks if any line in Dockerfile changed. So the new fixes will not get in.

## How to run it
```
docker build --pull --no-cache -t nginx-fixed .
trivy image --severity HIGH,CRITICAL nginx-fixed
```
