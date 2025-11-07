
APP_NAME       ?= app
IMAGE_TAG      ?= cross-demo:latest        
PKG            ?= ./...                    

HOST_OS  := $(shell uname -s | tr A-Z a-z) # linux/darwin
HOST_ARCH:= $(shell uname -m)              # x86_64/arm64

ifeq ($(HOST_ARCH),x86_64)
  HOST_GOARCH := amd64
else ifeq ($(HOST_ARCH),aarch64)
  HOST_GOARCH := arm64
else ifeq ($(HOST_ARCH),arm64)
  HOST_GOARCH := arm64
else
  HOST_GOARCH := amd64
endif

build:
	@echo "==> build host ($(HOST_OS)/$(HOST_GOARCH))"
	GOOS=$(HOST_OS) GOARCH=$(HOST_GOARCH) CGO_ENABLED=0 go build -o dist/$(APP_NAME) $(PKG)

.PHONY: linux
linux:
	@echo "==> build linux/amd64"
	GOOS=linux GOARCH=amd64 CGO_ENABLED=0 go build -o dist/$(APP_NAME)-linux-amd64 $(PKG)

.PHONY: darwin
darwin:
	@echo "==> build darwin/arm64"
	GOOS=darwin GOARCH=arm64 CGO_ENABLED=0 go build -o dist/$(APP_NAME)-darwin-arm64 $(PKG)

.PHONY: windows
windows:
	@echo "==> build windows/amd64"
	GOOS=windows GOARCH=amd64 CGO_ENABLED=0 go build -o dist/$(APP_NAME)-windows-amd64.exe $(PKG)

.PHONY: arm64
arm64:
	@echo "==> build $(HOST_OS)/arm64"
	GOOS=$(HOST_OS) GOARCH=arm64 CGO_ENABLED=0 go build -o dist/$(APP_NAME)-$(HOST_OS)-arm64 $(PKG)

.PHONY: amd64
amd64:
	@echo "==> build $(HOST_OS)/amd64"
	GOOS=$(HOST_OS) GOARCH=amd64 CGO_ENABLED=0 go build -o dist/$(APP_NAME)-$(HOST_OS)-amd64 $(PKG)

.PHONY: test
test:
	go test ./...

.PHONY: image
image:
	@echo "==> docker build image for HOST PLATFORM (no buildx)"
	docker build \
	  --build-arg TARGETOS=$(HOST_OS) \
	  --build-arg TARGETARCH=$(HOST_GOARCH) \
	  -t $(IMAGE_TAG) .


.PHONY: clean
clean:
	@echo "==> docker rmi $(IMAGE_TAG)"
	-docker rmi $(IMAGE_TAG)
