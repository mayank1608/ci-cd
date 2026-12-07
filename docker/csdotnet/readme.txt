=> Since we now have two containers/images:
Frontend (Angular/React)
Backend (.NET API)

=> the pipeline should:

Git Push
   ↓
Build .NET API
   ↓
Build Angular/React
   ↓
Unit Tests
   ↓
SonarQube
   ↓
Security Scan
   ↓
Build Backend Image
   ↓
Build Frontend Image
   ↓
Push Backend Image to ACR
   ↓
Push Frontend Image to ACR
   ↓
Deploy Both via Helm
   ↓
Smoke Test
   ↓
UAT
   ↓
Regression
   ↓
Production


=> Below is a complete enterprise-grade azure-pipelines.yml for:

ASP.NET Core 8 Web API
Angular/React Frontend
Docker
Azure Container Registry (ACR)
AKS
Helm
SonarQube
Snyk
Stage → UAT → Production
Smoke Tests
Regression Tests
Manual Approvals (via Environments)
Health Checks
Helm Rollback
Monitoring


For csdotnet-azure-pipeline-with-docker.yml YAML to work, you'll need:

Azure DevOps Service Connection → Azure-Service-Connection
ACR Service Connection → ACR-ServiceConnection
AKS Cluster → prod-aks-cluster
ACR → mycompanyacr.azurecr.io
Helm chart under helm/myapp
SonarQube service connection
Snyk service connection
Azure DevOps environments:
Stage
UAT
Production