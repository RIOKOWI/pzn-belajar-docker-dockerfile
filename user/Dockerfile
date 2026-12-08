FROM golang:1.18-alpine

RUN mkdir /app

RUN addgroup -S riogroup
RUN adduser -S -D -h /app rio riogroup
RUN chown -R rio:riogroup /app
USER rio

COPY main.go /app

EXPOSE 8080
CMD go run /app/main.go