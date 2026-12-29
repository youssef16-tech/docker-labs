#!/bin/bash

docker run -d --name demo --memory 100m  nginx:alpine
sleep 1

echo "=== PID namespace ==="
echo "From Arch:"
ps aux | grep "nginx: master"
echo "From inside the container:"
docker exec demo ps aux | grep "nginx: master"


echo "=== Mount namespace ==="
echo "From Arch:"
ls /home
echo "From inside the container:"
docker exec demo ls /home


echo "=== Cgroup ==="
echo "Memory limit in bytes:"
docker exec demo cat /sys/fs/cgroup/memory.max


echo "=== OverlayFS ==="
echo "Changes in the writable layer:"
docker exec demo touch /hello.txt
docker diff demo | grep hello

docker rm -f demo > /dev/null


