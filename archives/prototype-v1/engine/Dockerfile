FROM python:3.12-slim
WORKDIR /app
COPY requirements-documents.txt ./
RUN pip install --no-cache-dir -r requirements-documents.txt && useradd --create-home --uid 10001 sunu
COPY server.py client.html extraction.py retrieval.py ./
USER 10001
ENV SUNU_ENABLE_PAID_API=no PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
# Prototype loopback only. Do not publish a port or expose to the Internet.
CMD ["python", "server.py"]
