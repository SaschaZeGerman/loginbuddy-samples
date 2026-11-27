define BUILD_DOCKER
	docker build --no-cache --tag saschazegerman/loginbuddy-democlient:latest -f Dockerfile_democlient .
	docker build --no-cache --tag saschazegerman/loginbuddy-demoserver:latest -f Dockerfile_demoserver .
endef

# Compile the code and build the docker images
#
build_all:
	mvn clean package
	$(BUILD_DOCKER)