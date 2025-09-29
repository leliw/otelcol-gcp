export DOCKER_REGISTRY="europe-west3-docker.pkg.dev/development-428212/docker-eu"
export IMAGE_NAME="otelcol-gcp"
export IMAGE_VERSION="0.135.2"

docker build \
--tag $DOCKER_REGISTRY/$IMAGE_NAME:latest . 
#--progress=plain \

docker tag $DOCKER_REGISTRY/$IMAGE_NAME:latest $DOCKER_REGISTRY/$IMAGE_NAME:$IMAGE_VERSION
docker push $DOCKER_REGISTRY/$IMAGE_NAME:latest
docker push $DOCKER_REGISTRY/$IMAGE_NAME:$IMAGE_VERSION
