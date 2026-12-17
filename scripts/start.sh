#!/bin/bash
# scripts/start.sh: run by the CodeDeploy ApplicationStart hook on each instance (see appspec.yml).
set -e

REGISTRY=111111111111.dkr.ecr.us-east-2.amazonaws.com

aws ecr get-login-password --region us-east-2 | docker login -u AWS --password-stdin $REGISTRY
docker pull $REGISTRY/reporting-worker:latest

docker stop reporting-worker || true
docker rm reporting-worker || true
docker run -d --name reporting-worker -p 8080:8080 $REGISTRY/reporting-worker:latest
