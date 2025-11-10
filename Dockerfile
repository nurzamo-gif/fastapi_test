FROM python:3.12.8

WORKDIR /app

# Copy requirements.txt first, so Docker can find it
COPY requirements.txt .

RUN pip install -r requirements.txt

# Then copy the rest of your project
COPY . .

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
