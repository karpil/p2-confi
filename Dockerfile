FROM python:3.8-slim AS builder
WORKDIR /build
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

FROM python:3.8-slim
ENV PATH="/opt/venv/bin:$PATH" \
    PYTHONUNBUFFERED=1 \
    FLASK_APP=app.http.api.endpoints
WORKDIR /code
COPY --from=builder /opt/venv /opt/venv
COPY app ./app
COPY client_secrets.json ./client_secrets.json
EXPOSE 4433
CMD ["python", "-m", "flask", "run", "--host=0.0.0.0", "--port=4433"]
