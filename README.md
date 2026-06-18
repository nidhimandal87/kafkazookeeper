DevOps Challenge – Kafka Producer/Consumer on Kubernetes

Overview

This project demonstrates a containerized Kafka-based messaging application deployed on Kubernetes.

The solution consists of:

- Kafka Cluster
- Zookeeper
- Python Producer
- Python Consumer
- Docker Containerization
- Kubernetes Deployment Manifests
- Deployment Automation Script

The producer generates messages and publishes them to a Kafka topic. The consumer continuously listens to the topic and processes incoming messages.

---

Project Structure
```
.
├── consumer
│   ├── consumer.py
│   └── Dockerfile
├── producer
│   ├── producer.py
│   └── Dockerfile
├── k8s
│   └── apps
│       ├── zookeeper.yaml
│       ├── kafka-statefulset.yaml
│       ├── consumer.yaml
│       └── producer-job.yaml
├── scripts
│   ├── deploy.sh
│   └── stop-all.sh
├── docker-compose.yml
├── docs
└── README.md
```
---

Architecture
```
+-------------+
|  Producer   |
+-------------+
       |
       v
+-------------+
|    Kafka    |
+-------------+
       |
       v
+-------------+
|  Consumer   |
+-------------+
```
Kafka is coordinated by Zookeeper.

---

Prerequisites

- Docker
- Kubernetes Cluster (Minikube, Kind, EKS, AKS, GKE)
- kubectl
- Git

Verify installation:

docker --version
kubectl version --client
kubectl cluster-info

---

Build Docker Images

Producer:

docker build -t kafka-producer:latest ./producer

Consumer:

docker build -t kafka-consumer:latest ./consumer

---

Deploy Application

Run the deployment script:

chmod +x scripts/deploy.sh
./scripts/deploy.sh

The script performs the following actions:

1. Deploys Zookeeper
2. Deploys Kafka StatefulSet
3. Waits for Kafka readiness
4. Deploys Consumer
5. Runs Producer Job
6. Displays cluster status

---

Verify Deployment

Check pods:

kubectl get pods

Check services:

kubectl get svc

Expected output:
```
NAME                         READY   STATUS
zookeeper-xxxx               1/1     Running
kafka-0                      1/1     Running
consumer-xxxx                1/1     Running
producer-xxxxx               Completed
```
---

View Logs

Consumer Logs:

kubectl logs deployment/consumer

Producer Logs:

kubectl logs job/producer

Follow Consumer Logs:

kubectl logs -f deployment/consumer

---

Cleanup

Delete all deployed resources:

kubectl delete -f k8s/apps/

Or use:

./scripts/stop-all.sh

---

Technologies Used

- Python
- Apache Kafka
- Zookeeper
- Docker
- Kubernetes
- Bash Scripting

---

Key DevOps Practices Demonstrated

- Containerization using Docker
- Infrastructure as Code using Kubernetes Manifests
- Automated Deployment using Shell Scripts
- Stateful Application Deployment
- Log Verification and Monitoring
- Reproducible Environment Setup

---

Author
Nidhi




