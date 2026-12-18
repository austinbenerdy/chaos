FROM docker.io/library/golang:1.27.5-alpine AS build
WORKDIR /src
# The wildcard keeps this working before and after a go.sum exists.
COPY go.mod go.su[m] ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -o /out/app .

FROM docker.io/library/alpine:3.25
COPY --from=build /out/app /usr/local/bin/app
USER nobody
EXPOSE 8080
CMD ["app"]
