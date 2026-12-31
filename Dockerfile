FROM python:latest
WORKDIR /app
ENV DB_PASSWORD=Test@123
COPY . .
RUN pip install requests
CMD ["python", "app.py"]