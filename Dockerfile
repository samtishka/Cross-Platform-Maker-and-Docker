
FROM quay.io/projectquay/golang:1.22 AS build


ARG TARGETOS
ARG TARGETARCH


ENV GOOS=${TARGETOS} \
    GOARCH=${TARGETARCH} \
    CGO_ENABLED=0


WORKDIR /src


COPY go.mod go.sum* ./
RUN go mod download

COPY . .


RUN go build -o /bin/app ./...

RUN go test ./...


FROM quay.io/projectquay/golang:1.22


COPY --from=build /bin/app /usr/local/bin/app
ENTRYPOINT ["/usr/local/bin/app"]