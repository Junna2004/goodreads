# Makefile   (in C:\goodreads, next to docker-compose.yml)

.PHONY: build up down logs ps restart shell push

DOCKER_ID = ravimenon
VERSION = v1

build:
    docker compose build

up:
    docker compose up -d --build

down:
    docker compose down

logs:
    docker compose logs -f backend

ps:
    docker compose ps

restart:
    docker compose restart backend

shell:
    docker compose exec backend bash

push:
    docker tag goodreads-backend (DOCKERID)/goodreads-backend:(VERSION)
    docker tag goodreads-frontend (DOCKERID)/goodreads-frontend:(VERSION)
    docker push (DOCKERID)/goodreads-backend:(VERSION)
    docker push (DOCKERID)/goodreads-frontend:(VERSION)