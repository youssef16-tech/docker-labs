# Multi-stage build

**Problem:** With one stage, the image was 428 MB, because the compiler was shipped with the app.

**Fix:** I used two stages: the first builds the program, and the second copies only the program from it.

**Result:** `slim` is 16.7 MB and still prints the same message. `go version` fails in it because the compiler is not there.

## Run it

```bash
docker build -f Dockerfile.fat -t fat .
docker build -t slim .
docker images fat
docker images slim
```
