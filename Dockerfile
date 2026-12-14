FROM python:3.11-slim
WORKDIR /app
COPY app.zip .
RUN python -c "import zipfile; zipfile.ZipFile('app.zip').extractall('.')" && pip install --no-cache-dir -r requirements.txt
CMD ["python","app.py"]
