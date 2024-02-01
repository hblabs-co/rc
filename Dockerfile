####### Realtime Server
FROM golang:1.21 as rcrealtime
LABEL maintainer="Helmer Barcos helmer@barcos.co"
ENV WORKDIR=/hblabs.co/rc/realtime
WORKDIR $WORKDIR
COPY realtime/go.mod realtime/go.sum ./
COPY go.work ../
RUN go install github.com/cosmtrek/air@latest
RUN go install github.com/go-delve/delve/cmd/dlv@latest
RUN go mod download && go mod verify
CMD air -c .air.toml

#### Webclient
FROM node:20 as rcwebclient_development
LABEL maintainer="Helmer Barcos - helmer@barcos.co"
ENV WORKDIR=/hblabs.co/rc/webclient
WORKDIR $WORKDIR
RUN apt update
RUN npm install -g npm@10.2.1
COPY webclient/package*.json webclient/tsconfig.json $WORKDIR/
COPY webclient $WORKDIR
RUN npm i
CMD npm run dev