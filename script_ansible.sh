#!/bin/bash
docker run -d --name centos7 centos:7 sleep infinity
docker run -d --name ubuntu ubuntu:latest sleep infinity
docker exec ubuntu apt-get update
docker exec ubuntu apt-get install -y python3
docker run -d --name fedora pycontribs/fedora sleep infinity

ansible-playbook -i ./playbook/inventory/prod.yml ./playbook/site.yml --ask-vault-pass

docker rm -f $(docker ps -aq)