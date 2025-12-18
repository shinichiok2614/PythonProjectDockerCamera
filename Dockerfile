FROM python:3.10-slim

# ===============================
# Cài thư viện hệ thống cần thiết
# ===============================
RUN apt-get update && apt-get install -y \
    ffmpeg \
    libsm6 \
    libxext6 \
    libglib2.0-0 \
    libgl1 \
    && rm -rf /var/lib/apt/lists/*

# ===============================
# Thư mục làm việc
# ===============================
WORKDIR /app

# ===============================
# Cài Python packages
# ===============================
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# ===============================
# Copy source code
# ===============================
COPY app.py .

# ===============================
# Run
# ===============================
CMD ["python", "app.py"]
