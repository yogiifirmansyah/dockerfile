FROM golang:1.18-alpine

RUN mkdir /app

RUN addgroup -S yfgroup
RUN adduser -S -D -h /app yfuser yfgroup
RUN chown -R yfuser:yfgroup /app

USER yfuser

COPY main.go /app

EXPOSE 8080
CMD go run /app/main.go


