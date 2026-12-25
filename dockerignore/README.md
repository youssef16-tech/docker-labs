# dockerignore

How a password leaks into a Docker image, and how to stop it.

## The problem
`COPY . /app/` put everything inside the image, so anyone who downloads it can read the `.env` file.

## The fix
I added a `.dockerignore` file. Docker ignores any name on its list.

## What surprised me
The `Dockerfile` also got into the image, because I didn't add it to `.dockerignore`.

## How to run
```sh
echo "PASSWORD=fake123" > .env
docker build -t safe .
docker run --rm safe ls -a /app
```
