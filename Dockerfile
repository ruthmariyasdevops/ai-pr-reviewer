FROM python:3.13-slim
WORKDIR /app
RUN pip install requests==2.34.2 --no-cache-dir
COPY . .
RUN useradd app
USER app
CMD ["python", "app.py"]
HEALTHCHECK CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8000')"