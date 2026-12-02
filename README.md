# CloudForge Containers

A containerized multi-tier application built with Docker and Docker Compose. The project demonstrates how to package an application, orchestrate multiple services, configure networking, manage persistent storage, and monitor container health.

## Architecture

![CloudForge Docker Architecture](docs/diagrams/docker-architecture.png)

## Technologies

- Docker & Docker Compose
- PHP 8.4 with Apache
- MySQL 8.4
- Docker Networks & Named Volumes
- Environment Variables & Health Checks

## Key Features

- **Custom Docker Image:** Containerized the PHP application using a custom Dockerfile.
- **Multi-Container Orchestration:** Managed the application and database using Docker Compose.
- **Service Networking:** Connected containers through a dedicated network without exposing the database to the host.
- **Persistent Storage:** Used a named volume to preserve database data across container recreation.
- **Configuration Management:** Used environment variables to separate configuration from application code.
- **Health Checks:** Configured service health checks and startup dependencies.

## Project Structure

```text
cloudforge-containers/
├── app/
├── database/
├── docs/
│   ├── diagrams/
│   └── screenshots/
├── Dockerfile
├── compose.yaml
├── .env.example
└── .gitignore
```

## Getting Started

### Prerequisites
- Docker Desktop
- Git

### Run Locally

1. Clone the repository:

   ```bash
   git clone https://github.com/razan-banab/cloudforge-containers.git
   cd cloudforge-containers
   ```

2. Create your environment file:

   ```powershell
   Copy-Item .env.example .env
   ```

3. Update `.env` with your local database credentials.

4. Validate the Compose configuration:

   ```bash
   docker compose config -q
   ```

5. Build and start the services:

   ```bash
   docker compose up -d --build
   ```

6. Access the application:

   `http://localhost:8080`

## Verification

The project was tested to verify:

- Successful application and database startup.
- Healthy container states.
- Application-to-database connectivity.
- Database persistence after container recreation.
- Database isolation from direct host access.

## Screenshots

### Running Containers
![Running Containers](docs/screenshots/containers-running.png)

### Healthy Services
![Healthy Services](docs/screenshots/healthy-containers.png)

### Docker Network
![Docker Network](docs/screenshots/docker-network.png)

### Database Persistence
![Database Persistence](docs/screenshots/database-persistence.png)

### Application Registration
![Application Registration](docs/screenshots/application-registration.png)

## Cleanup

Stop and remove containers and the Compose network:

```bash
docker compose down
```

To also remove the database volume and its stored data:

```bash
docker compose down -v
```

**Warning:** The second command permanently removes the project's stored database data.

## Future Improvements

- Deploy containers to AWS ECS Fargate.
- Store images in Amazon ECR.
- Use Amazon RDS for managed database hosting.
- Provision infrastructure with Terraform.
- Implement GitHub Actions CI/CD with Trivy scanning and AWS OIDC authentication.