# AWS Self-Healing Web Application using Terraform

This project demonstrates how to build a **production-grade, self-healing web application on AWS** using **Terraform** as Infrastructure as Code (IaC).  
The architecture automatically **scales, recovers from failures, and maintains high availability** by leveraging **EC2 Auto Scaling Groups, Application Load Balancer (ALB), and Amazon CloudWatch**.

The project simulates real-world production scenarios such as **sudden traffic spikes**, **instance failures**, and **capacity changes**, while remaining **cost-effective, resilient, and highly available**.

---

## 🧩 Project Overview

In this project, you will construct a web application infrastructure that can automatically adjust its capacity based on incoming traffic and system health.

The core concept revolves around **AWS Auto Scaling**, which dynamically launches or terminates EC2 instances based on predefined scaling policies. This ensures the application remains responsive even during unexpected demand surges or infrastructure failures.

By the end of this project, you will have:
- A load-balanced web application
- Automatically scaling EC2 instances
- Self-healing infrastructure
- Real-time monitoring and alerting
- A foundation ready for **Blue/Green deployments**

---

## ❓ Problem This Project Solves

Traditional single-server or manually managed infrastructures face several challenges:

- Downtime during traffic spikes
- Manual intervention required for scaling
- Single points of failure
- Over-provisioning or under-provisioning of resources
- Lack of visibility into system performance

This project solves those problems by:

- **Automatically scaling infrastructure** to match traffic demand
- **Replacing unhealthy EC2 instances** without human intervention
- **Distributing traffic evenly** using an Application Load Balancer
- **Monitoring system health in real time** using CloudWatch metrics and alarms
- **Optimizing costs** by scaling down when demand decreases

Overall, this project demonstrates how modern cloud-native architectures achieve **high availability, resilience, and operational efficiency**.

---

## 🛠️ Technology Stack

- **Amazon EC2** – Virtual compute servers
- **Launch Templates** – Define EC2 instance configuration
- **Application Load Balancer (ALB)** – Distributes incoming traffic
- **Auto Scaling Groups (ASG)** – Manages instance scaling and healing
- **Amazon CloudWatch** – Monitoring, metrics, and alarms
- **Scaling Policies**
  - Target tracking
  - Step scaling
  - Scheduled scaling
- **Terraform** – Infrastructure as Code (IaC)
- **Apache Bench (ab)** – Optional load testing tool

---

## 🏗️ Architecture Overview

- Incoming user traffic is routed through an **Application Load Balancer**
- ALB forwards requests to a **Target Group**
- Target Group routes traffic to EC2 instances in an **Auto Scaling Group**
- **Launch Templates** define how EC2 instances are created
- **CloudWatch** monitors metrics such as CPU utilization
- **Scaling policies** automatically add or remove instances
- Unhealthy instances are automatically replaced

---

## 🏗️ Architecture Diagram

<p align="center">
  <img src="doc/images/aws-self-healing-webapp-terraform-architecture.png" alt="AWS Self-Healing Web Application Architecture" width="850"/>
</p>

---

## 📂 Project Structure

```text
aws-self-healing-webapp-terraform/
├── README.md
├── doc/
│   └── images/
│       └── self-healing-webapp-architecture.png
├── infra/
│   ├── modules/
│   │   ├── vpc/
│   │   ├── alb/
│   │   ├── asg/
│   │   ├── cloudwatch/
│   │   └── iam/
│   └── envs/
│       ├── dev/
│       ├── stage/
│       └── prod/
└── scripts/
    └── load-test.sh
