# site-image
My own nginx image with a static page, published on Docker Hub.

## Run it
```
docker run -d --name hub-test -p 8085:80 youssef16tech/my-site:1.1
```
Then open localhost:8085

## Roll back
```
docker rm -f hub-test
docker run -d --name hub-test -p 8085:80 youssef16tech/my-site:1.0
curl localhost:8085
```

## What I learned
- docker rm needs the container name, docker rmi needs the image name
- Never push over an old tag, because I need the old version to roll back
