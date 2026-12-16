FROM alpine:latest

RUN apk add --no-cache ca-certificates unzip wget

ARG PB_VERSION=0.23.6

RUN wget -q https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip -O /tmp/pb.zip \
    && unzip /tmp/pb.zip -d /pb/ \
    && rm /tmp/pb.zip \
    && chmod +x /pb/pocketbase

EXPOSE 8080

CMD /pb/pocketbase superuser upsert "abdallahbentorkiia111@gmail.com" "PromptForge2026#Admin" --dir=/pb/pb_data && /pb/pocketbase serve --http=0.0.0.0:8080 --dir=/pb/pb_data
