# Under the hood: what a container really is

A container is a normal process that uses the host's kernel.
A VM is different because it has its own kernel.

## Run it

```
bash inspect.sh
```

## What it proves

- **PID namespace:** nginx has a big PID (like 34857) on the host, but PID 1 inside, because it was the first process started in that container. 
- **Mount namespace:** the container's `/home` is empty, because the container has its own /home from the image, not the host's.
- **Cgroup:** `memory.max` shows 104857600, which is 104857600/(1024 x 1024) =100MB.
- **OverlayFS:** `/hello.txt` is in the writable layer, so when the container is deleted, it's also deleted.
