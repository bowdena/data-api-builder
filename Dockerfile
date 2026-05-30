# Alternative to the volume mount in compose.yaml: bake the config into a
# custom image. Build with:  docker build -t dab-local:1 .
# Run with:  docker run --name dab --publish 5000:5000 \
#   --add-host host.docker.internal:host-gateway \
#   --env DATABASE_CONNECTION_STRING="Host=host.docker.internal;Port=5432;Database=filerating;Username=<user>;Password=<password>;" \
#   --detach dab-local:1
FROM mcr.microsoft.com/azure-databases/data-api-builder:latest
COPY dab-config.json /App/dab-config.json
