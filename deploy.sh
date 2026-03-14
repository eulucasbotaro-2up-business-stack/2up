#!/bin/bash
set -e

STACK_NAME="${STACK_NAME:-2up}"

echo "Deploying stack: $STACK_NAME"

# Initialize swarm if not already active
if ! docker info --format '{{.Swarm.LocalNodeState}}' | grep -q active; then
  echo "Initializing Docker Swarm..."
  docker swarm init
fi

# Deploy the stack
docker stack deploy -c docker-compose.yml "$STACK_NAME"

echo "Stack deployed. Services:"
docker stack services "$STACK_NAME"
