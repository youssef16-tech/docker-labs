# Reverse proxy with HTTPS

Two containers: `proxy` (nginx) and `app`.

```
browser --> proxy --> app
```

## What each part does

- The proxy is the only container with `ports:`, so visitors can't reach the service directly
- HTTPS encrypts the data between users and proxy
- If someone opens the `http://` address, the proxy will redirect them to `https://`

## How to run it

The `.pem` files are not in this repo because the private key must stay secret.
So make your own first:

```bash
cd reverse-proxy
openssl req -x509 -newkey rsa:2048 -nodes -days 365 \
  -subj "/CN=localhost" \
  -addext "subjectAltName=DNS:localhost" \
  -keyout key.pem \
  -out cert.pem
```

Then start it and test it:

```bash
docker compose up -d
curl -L -I --cacert cert.pem http://localhost:8088
```

You should see `301`, then `200`.

## What broke and what I learned

- I got a `502` because `proxy_pass` pointed to port 4000, where nothing was
listening, and I found the reason in `docker compose logs proxy`.
- `curl` refused my certificate because it was self-signed, not signed by a trusted CA
- I thought `app` would log the redirect too, but it didn't. `proxy` answered by itself.
