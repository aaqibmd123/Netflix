# deploy.sh
#!/bin/bash

set -e

REGION="<region>"
AWS_ACCOUNT_ID="<aws_account_id>"
EKS_CLUSTER_NAME="<eks-cluster-name>"
REPO_NAME="netflix"
IMAGE_TAG="latest"

# Authenticate Docker with ECR
echo "Authenticating Docker with ECR..."
aws ecr get-login-password --region $REGION | docker login --username AWS --password-stdin $AWS_ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com

# Build Docker image
echo "Building Docker image..."
docker build -t $REPO_NAME .

# Tag Docker image
echo "Tagging Docker image..."
docker tag $REPO_NAME:$IMAGE_TAG $AWS_ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/$REPO_NAME:$IMAGE_TAG

# Push Docker image to ECR
echo "Pushing Docker image to ECR..."
docker push $AWS_ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/$REPO_NAME:$IMAGE_TAG

# Update kubeconfig
echo "Updating kubeconfig..."
aws eks update-kubeconfig --name $EKS_CLUSTER_NAME --region $REGION

# Deploy to EKS
echo "Deploying to EKS..."
kubectl apply -f deployment.yaml

# Done
echo "Deployment completed successfully!"