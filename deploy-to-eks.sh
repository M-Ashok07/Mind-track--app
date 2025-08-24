#!/bin/bash
set -xe

APP_DIR="/home/Project/Brain-Tasks-App"

echo ">>> Updating kubeconfig for EKS..."
aws eks update-kubeconfig --region ap-south-1 --name brain-tasks-cluster-2

echo ">>> Applying all Kubernetes manifests in k8s/..."
kubectl apply -f "$APP_DIR/k8s/"

echo ">>> Deployment to EKS completed successfully!"

