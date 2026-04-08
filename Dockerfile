FROM python:3.12-slim

WORKDIR /app
COPY main.py .
COPY requirements.txt .

RUN adduser --disabled-password  --shell "/sbin/nologin" --no-create-home "app"

RUN pip3 install --no-cache-dir -r requirements.txt

USER app

ENTRYPOINT [ "uvicorn", "main:app", "--host", "0.0.0.0" ]
