# Use a lightweight official Python image
FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Copy only requirements first (caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application
COPY . .

# I include this to run tests by default
CMD ["pytest", "-v"]