# NexGen | Production-Grade Multi-Tier AWS Application

[![CI/CD Pipeline](https://github.com/yourusername/multi-tier-app/actions/workflows/deploy.yml/badge.svg)](https://github.com/yourusername/multi-tier-app/actions)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

NexGen is a high-availability, 3-tier cloud application built on AWS using the "Infrastructure as Code" (IaC) paradigm. It features a responsive frontend, a containerized Flask REST API, and a secure Amazon RDS database, all orchestrated via Terraform and deployed through a robust GitHub Actions CI/CD pipeline.

---

## 🏗️ Architecture Overview

The application follows a **3-Tier Architecture** pattern for maximum security, scalability, and modularity.

### The Flow:
1.  **Entry Point**: Users access the application via a custom domain managed by **Route 53**.
2.  **Security**: Traffic is encrypted in transit using an SSL/TLS certificate from **AWS Certificate Manager (ACM)**.
3.  **Load Balancing**: An **Application Load Balancer (ALB)** in public subnets receives traffic and performs health checks.
4.  **Compute Tier**: An **Auto Scaling Group (ASG)** manages a fleet of EC2 instances in private subnets. These instances run the Flask API as a systemd service.
5.  **Database Tier**: An **Amazon RDS MySQL** instance stores product data in isolated private subnets, accessible only by the application tier.
6.  **Observability**: **CloudWatch** collects system metrics and application logs for real-time monitoring and alerting.

---

## 🛠️ Technology Stack

| Layer | Technologies |
| :--- | :--- |
| **Frontend** | HTML5, CSS3 (Glassmorphism), Vanilla JavaScript |
| **Backend** | Python 3.11, Flask, SQLAlchemy, Gunicorn |
| **Database** | MySQL 8.0, Amazon RDS |
| **Infrastructure** | Terraform (HCL), AWS (VPC, EC2, ALB, ASG, IAM, Route53, ACM) |
| **Containerization** | Docker, Docker Compose |
| **CI/CD** | GitHub Actions |
| **Monitoring** | Amazon CloudWatch, SNS |

---

## 📂 Project Structure

```text
├── .github/workflows/      # CI/CD Pipeline (GitHub Actions)
├── backend/                # Flask API Source Code
│   ├── Dockerfile          # Production container build
│   ├── app.py              # API Entry point
│   ├── models.py           # Database schema
│   └── requirements.txt    # Python dependencies
├── frontend/               # Static Web Dashboard
│   ├── index.html          # UI Structure
│   ├── style.css           # Glassmorphism styling
│   └── script.js           # API integration logic
├── terraform/              # Infrastructure as Code
│   ├── modules/            # Reusable components (VPC, RDS, ALB, etc.)
│   ├── main.tf             # Root orchestration
│   └── terraform.tfvars    # Environment variables
└── docker-compose.yml      # Local development orchestration
```

---

## 🚀 Getting Started

### Prerequisites
*   [AWS Account](https://aws.amazon.com/) with CLI access configured.
*   [Terraform](https://www.terraform.io/) installed locally.
*   [Docker Desktop](https://www.docker.com/) for local testing.

### Local Development
1.  Clone the repository:
    ```bash
    git clone https://github.com/yourusername/multi-tier-app.git
    cd multi-tier-app
    ```
2.  Spin up the local environment:
    ```bash
    docker compose up -d
    ```
3.  Access the frontend at `http://localhost:80` (ensure your backend is correctly linked).

### AWS Deployment
1.  Navigate to the terraform directory:
    ```bash
    cd terraform
    ```
2.  Initialize and deploy:
    ```bash
    terraform init
    terraform plan -var="db_password=YourPassword" -var="domain_name=example.com"
    terraform apply -auto-approve
    ```

---

## 🛡️ Security & Reliability

*   **Principle of Least Privilege**: IAM roles and tiered Security Groups ensure minimal access.
*   **Zero Public Exposure**: Application and Database tiers reside in private subnets with no public IPs.
*   **Automated Backups**: RDS is configured with a 7-day automated backup retention.
*   **High Availability**: Deployed across multiple Availability Zones with automatic failover.

---

## 📈 Monitoring & Alerts

The application is integrated with **Amazon CloudWatch**:
*   **Metrics**: CPU, RAM, Disk, and Load Balancer health.
*   **Logs**: Application logs are streamed directly to CloudWatch Log Groups.
*   **Alarms**: Automated SNS email notifications for system failures or high resource usage.

---

## 💡 Future Enhancements

*   **Caching**: Implement Amazon ElastiCache (Redis) to improve API response times.
*   **Serverless**: Migrate the Flask API to AWS Lambda or Fargate for a serverless compute tier.
*   **CDN**: Add Amazon CloudFront for global content delivery and reduced latency.
*   **WAF**: Deploy AWS Web Application Firewall to protect against common web exploits.

---

## 📄 License
This project is licensed under the MIT License - see the LICENSE file for details.
