#!/bin/bash

set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
K8S_DIR="$PROJECT_ROOT/k8s/apps"

echo "=================================================="
echo "DEVOPS CHALLENGE - KUBERNETES DEPLOYMENT"
echo "=================================================="

echo ""
echo "Checking Kubernetes connectivity..."
kubectl cluster-info >/dev/null

echo "Kubernetes cluster is reachable."

echo ""
echo "Creating Zookeeper..."
kubectl apply -f "$K8S_DIR/zookeeper.yaml"

echo ""
echo "Creating Kafka..."
kubectl apply -f "$K8S_DIR/kafka-statefulset.yaml"

echo ""
echo "Waiting for Zookeeper rollout.."
kubectl rollout status deployment/zookeeper --timeout=180s

echo ""
echo "Waiting for Kafka rollout..."
kubectl rollout status statefulset/kafka --timeout=300s

echo ""
echo "Deploying Consumer..."
kubectl apply -f "$K8S_DIR/consumer.yaml"

echo ""
echo "Waiting for Consumer rollout..."
kubectl rollout status deployment/consumer --timeout=180s

echo ""
echo "Running Producer Job..."
kubectl apply -f "$K8S_DIR/producer-job.yaml"

echo ""
echo "Current Cluster Status as below"
echo "=================================================="
kubectl get pods -o wide
echo ""
kubectl get svc
echo ""

echo "=================================================="
echo "DEPLOYMENT COMPLETED SUCCESSFULLY"
echo "=================================================="

echo ""
echo "Useful Commands:"
echo "kubectl get pods"
echo "kubectl get pods -n kafka-demo"
echo "kubectl logs deployment/consumer"
echo "kubectl logs job/producer"
echo "kubectl delete job producer --ignore-not-found=true"
echo ""