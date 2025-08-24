# Use official Python runtime as a base image
FROM python:3.9-slim

# Set the working directory in the container
WORKDIR /app

# Copy requirements file first to leverage Docker cache
COPY requirements.txt .

# Install any needed packages specified in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the current directory contents into the container at /app
COPY . .

# Make port 8200 available to the world outside this container
EXPOSE 8200

# Define environment variable
ENV NAME HeartDiseaseAPI

# Run the application
CMD ["uvicorn", "heart_api:app", "--host", "0.0.0.0", "--port", "8200"]
