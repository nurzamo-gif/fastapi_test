FROM python:3.12.8

WORKDIR /app

# Copy requirements.txt first, so Docker can find it
COPY requirements.txt .

RUN pip install -r requirements.txt

# Then copy the rest of your project
COPY . .

CMD ["python", "main.py"]