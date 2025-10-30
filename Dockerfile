# Use an official Python runtime as a parent image
FROM python:3.8

# Set the working directory in the container
WORKDIR /app

# Install system dependencies for MySQL client
RUN apt-get update && \
    apt-get install -y pkg-config default-libmysqlclient-dev build-essential libssl-dev libffi-dev libpq-dev gcc  && \
    rm -rf /var/lib/apt/lists/*


RUN apt-get update && apt-get install -y \
    git \
    wget \
    # Install Microsoft repository key and package source
    && wget https://packages.microsoft.com/config/ubuntu/20.04/packages-microsoft-prod.deb -O packages-microsoft-prod.deb \
    && dpkg -i packages-microsoft-prod.deb \
    && rm packages-microsoft-prod.deb \
    # Install .NET SDK
    && apt-get update \
    && apt-get install -y dotnet-sdk-8.0 \
    # Clean up to reduce image size
    && rm -rf /var/lib/apt/lists/*

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Install the required system packages
RUN pip install --upgrade pip \
    && pip install --no-cache-dir \
    artifacts-keyring \
    twine

# Copy the requirements file into the container
COPY requirements.txt .

# Upgrade pip
RUN pip install --upgrade pip


# Install python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code into the container
COPY . .
# Expose port 80
EXPOSE 80
# CMD to start the application
CMD ["python", "manage.py", "runserver", "0.0.0.0:80", "--noreload"]
