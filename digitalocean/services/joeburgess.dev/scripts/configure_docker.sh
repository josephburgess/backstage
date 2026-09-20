#!/bin/bash

cat >/etc/docker/daemon.json <<'DOCKER'
{
  "ipv6": true,
  "fixed-cidr-v6": "2001:db8:1::/64"
}
DOCKER

systemctl restart docker
