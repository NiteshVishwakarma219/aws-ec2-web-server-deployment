# 🚀 AWS 3-Tier Architecture Deployment

## 📌 Overview
This project demonstrates a highly available, scalable, and secure **3-tier architecture** on AWS.

It separates infrastructure into:
- 🌐 Web Tier (Presentation Layer)
- ⚙️ Application Tier (Logic Layer)
- 🗄️ Database Tier (Data Layer)

---

## 🏗️ Architecture

![Architecture Diagram](architecture-diagram.png)

### 🔄 Data Flow
User → Load Balancer → Web Server → App Server → Database

---

## 🧰 AWS Services Used

- EC2 (Elastic Compute Cloud)
- RDS (MySQL Database)
- VPC (Virtual Private Cloud)
- Application Load Balancer (ALB)
- Auto Scaling
- IAM (Identity & Access Management)

---

## ⚙️ Deployment Steps

### 1️⃣ Create VPC
- CIDR: 10.0.0.0/16

### 2️⃣ Create Subnets
- Public Subnet → Web Tier
- Private Subnet → App Tier
- Private Subnet → Database Tier

### 3️⃣ Internet Gateway
- Attach to VPC
- Enable internet access

### 4️⃣ Launch EC2 Instances

#### Web Tier (Public)
- Apache installed
- Accessible via Load Balancer

#### App Tier (Private)
- No public IP
- Internal communication only

### 5️⃣ Configure RDS
- MySQL database
- Private subnet
- No public access

### 6️⃣ Setup Load Balancer
- Distributes traffic to web servers

### 7️⃣ Configure Security Groups

| Layer | Ports | Access |
|------|------|--------|
| Web | 80 | Public |
| App | 8080 | Web only |
| DB | 3306 | App only |

---

## 🔐 Security Best Practices

- Use IAM roles instead of credentials
- Keep DB private
- Restrict SSH access
- Use Security Groups as firewall

---

## 📸 Screenshots

![VPC](screenshots/vpc.png)
![EC2](screenshots/ec2.png)
![RDS](screenshots/rds.png)
![ALB](screenshots/alb.png)

---

## 📁 Project Structure


aws-3tier-architecture/
│
├── README.md
├── architecture-diagram.png
├── screenshots/
│ ├── vpc.png
│ ├── ec2.png
│ ├── rds.png
│ └── alb.png
│
└── scripts/
├── web.sh
└── app.sh


---

## 🚀 Features

- High Availability
- Fault Tolerant
- Scalable Infrastructure
- Secure Network Design

---

## 🎯 Resume Description

Deployed a scalable 3-tier architecture on AWS using EC2, RDS, and VPC. Configured Application Load Balancer, Auto Scaling, and secure networking using public/private subnets and security groups.

---

## 👨‍💻 Author

Nitesh Vishwakarma  
Cloud & Security Enthusiast