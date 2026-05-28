#!/bin/bash
echo "==> Deteniendo y eliminando contenedores antiguos..."
docker stop samplerunning 2>/dev/null || true
docker rm samplerunning 2>/dev/null || true

echo "==> Construyendo la nueva imagen Docker..."
docker build -t sampleapp .

echo "==> Iniciando el contenedor en el puerto 9999..."
docker run -d -p 9999:9999 --name samplerunning sampleapp

echo "==> Estado actual del contenedor:"
docker ps -a
