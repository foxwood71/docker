#!/bin/bash
set -u

docker compose down
docker volume rm $(docker volume ls -q)
docker rmi $(docker images -q)
sudo rm -rf vol/pgsql vol/pgadm vol/gitea/etc vol/gitea/data
mkdir -p vol/pgsql vol/pgadm vol/gitea/etc vol/gitea/data