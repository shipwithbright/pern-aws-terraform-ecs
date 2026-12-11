# PERN Bond Trading Platform on AWS

A full-stack investment platform (PostgreSQL, Express, React, Node.js) deployed on AWS with Terraform, containerised with Docker, and built by GitHub Actions. This is a portfolio project demonstrating a DevOps workflow from code to cloud.

## Overview

Members sign in to view a personalised dashboard of their investments, bond and crop price feeds, trade history, and portfolio performance. Trades follow an advisory model: a member submits a request and the fund manager executes it.

## Architecture

```
Browser -> ALB -> ECS Fargate (frontend: nginx, backend: Express) -> RDS PostgreSQL
                       ^
        ECR <- GitHub Actions (build, scan, push)
```

## Tech Stack

| Layer | Tools |
|---|---|
| Frontend | React, TypeScript, Vite, Tailwind CSS, Recharts |
| Backend | Node.js, Express, JWT, bcrypt |
| Database | PostgreSQL 16 (RDS) |
| Containers | Docker, Docker Compose, nginx |
| CI/CD | GitHub Actions, GHCR, ECR |
| Infrastructure | Terraform (S3 remote state), VPC, ECR, RDS, ECS Fargate, ALB |
| Observability | CloudWatch |

## Repository Structure

```
.
├── frontend/            React app, Dockerfile, nginx.conf
├── backend/             Express API, Dockerfile, database schema and seed
├── infra/
│   ├── bootstrap/       S3 bucket for Terraform state
│   └── envs/dev/        VPC, security groups, ECR, RDS
├── .github/workflows/   CI pipeline
├── compose.yaml         Local stack (db, backend, frontend)
└── .env.example         Required environment variables
```

## Getting Started

**Prerequisites:** Docker, Node.js 22+, Terraform 1.10+, AWS CLI v2.

Run the full stack locally:

```bash
cp .env.example .env        # then set real values
docker compose up --build
docker compose exec backend node seed.js
```

Open `http://localhost:8080` and sign in with `M001` / `M001123`.

Deploy infrastructure:

```bash
cd infra/envs/dev
terraform init
terraform plan
terraform apply
```

## Design Decisions

- **Public subnets for the app, private for the database.** This avoids a NAT gateway (about $32/month) while the database stays unreachable from the internet.
- **RDS manages its own password** through Secrets Manager, so no credentials appear in code or Terraform state.
- **Remote state in S3 with locking** keeps state safe and shareable with CI.
- **Images tagged by commit SHA** so every deployment is traceable and reversible.
- **Free-tier sizing** (`db.t4g.micro`, single AZ, 20 GB) because this is a portfolio project, not production.

## Status and Roadmap

- [x] Frontend and backend
- [x] Dockerfiles and Compose stack
- [x] CI: lint, build, publish images
- [x] Terraform: VPC, ECR, RDS
- [x] ECS Fargate services and ALB
- [x] CloudWatch logs and alarms
- [x] CI deploy to AWS using GitHub OIDC
- [ ] Kubernetes manifests and Argo CD (GitOps)

## Security Notes

Never commit `.env`, `*.tfstate`, or `*.pem` files. Production deployments must set a strong `JWT_SECRET`, and the backend must be changed to refuse to start without it.

## Author

Bright. Built as a DevOps portfolio project.
