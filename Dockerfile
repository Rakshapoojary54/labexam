FROM python:3.11-slim
MORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
