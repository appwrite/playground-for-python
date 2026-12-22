FROM python:3.15-alpine@sha256:13776e2caf0d34b5e76aedb7cec8682d4912b694e2cfda15ec7391124c1d211b
WORKDIR /app
RUN apk update && apk add git
COPY requirements.txt requirements.txt
RUN pip3 install -r requirements.txt
COPY . .
CMD python playground.py
