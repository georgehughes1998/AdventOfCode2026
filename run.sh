#!/bin/bash

docker run --rm --env POSTGRES_HOST_AUTH_METHOD=trust --volume ./scripts:/docker-entrypoint-initdb.d --volume ./data:/aoc/data postgres
