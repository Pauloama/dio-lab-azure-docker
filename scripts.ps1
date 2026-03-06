docker build -t blog-paulo-app:latest .

docker run -d -p 8080:80 --name blog-paulo-app blog-paulo-app:latest

az login

az group create --name blog-paulo-app-rg --location eastus

az acr create --resource-group blog-paulo-app-rg --name blogpauloappacr --sku Basic

az acr login --name blogpauloappacr

docker tag blog-paulo-app:latest blogpauloappacr.azurecr.io/blog-paulo-app:latest

docker push blogpauloappacr.azurecr.io/blog-paulo-app:latest

az containerapp env create --name blog-paulo-app-env --resource-group blog-paulo-app-rg --location eastus

az containerapp create --name blog-paulo-app --resource-group blog-paulo-app-rg --environment blog-paulo-app-env --image blogpauloappacr.azurecr.io/blog-paulo-app:latest --target-port 80 --ingress 'external' --registry-server blogpauloappacr.azurecr.io --registry-username <ACR_USERNAME> --registry-password <ACR_PASSWORD>