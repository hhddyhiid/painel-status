FROM golang:1.22-alpine AS build
WORKDIR /src
COPY go.mod ./
COPY main.go ./
RUN CGO_ENABLED=0 go build -trimpath -ldflags "-s -w" -o /painel .

FROM alpine:3.20 AS runtime
RUN apk add --no-cache ca-certificates \
 && adduser -D -u 1000 app
WORKDIR /app
COPY --from=build /painel /painel
ENV PORT=8080
EXPOSE 8080
CMD ["/painel"]
