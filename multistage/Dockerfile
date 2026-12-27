FROM golang:alpine AS kitchen
WORKDIR /src
COPY main.go .
RUN go build -o app main.go 


FROM alpine:latest
COPY --from=kitchen /src/app /app
CMD ["/app"]
