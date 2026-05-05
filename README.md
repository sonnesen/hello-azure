# Hello Azure with Spring Boot

This is a sample Spring Boot application that demonstrates how to deploy a Spring Boot application to Azure Container Apps.

## Prerequisites
- Java 17 or later
- Maven 3.6 or later
- Azure CLI
- An Azure account

## Building the Application
To build the application, run the following command in the terminal:
```bash
mvn clean package
```
This will create a JAR file in the `target` directory.

## Running the Application Locally
To run the application locally, use the following command:
```bash
java -jar target/hello-azure-spring-boot-0.0.1-SNAPSHOT.jar
```
This will start the application on `http://localhost:8080`. You can access it in your browser or use curl:
```bash
curl http://localhost:8080/hello
```
You should see a message that says "Hello Azure with Spring Boot!".

## Deploying to Azure Container Apps
To deploy the application to Azure Container Apps, follow these steps:
1. Create a Docker image of the application:
```bash
docker build -t hello-azure-spring-boot .
```
2. Log in to Azure
```bash
az login
```
3. Create a resource group in Azure:
```bash
az group create --name <your-resource-group> --location <your-location>
```
4. Create an Azure Container Registry:
```bash
az acr create --resource-group <your-resource-group> --name <your-registry-name-without-dashes> --sku Basic
```
5. Log in to the Azure Container Registry:
```bash
az acr login --name <your-registry-name-without-dashes>
```
6. Tag the Docker image for Azure Container Registry:
```bash
docker tag hello-azure-spring-boot <your-registry-name-without-dashes>.azurecr.io/hello-azure-spring-boot
```
7. Push the Docker image to Azure Container Registry:
```bash
docker push <your-registry-name-without-dashes>.azurecr.io/hello-azure-spring-boot
```
8. Create an Azure Container Apps environment:
```bash
az containerapp env create --name <your-environment-name> --resource-group <your-resource-group> --location <your-location>
```
9. Create an Azure Container App using the pushed image:
```bash
az containerapp create --resource-group <your-resource-group> --name hello-azure-spring-boot --image <your-registry-name-without-dashes>.azurecr.io/hello-azure-spring-boot --target-port 8080 --ingress external --registry-username <your-registry-username> --registry-password <your-registry-password> --environment <your-environment-name> --registry-server <your-registry-name-without-dashes>.azurecr.io
```
10. Once the container app is running, get its public URL with:
```bash
az containerapp show --resource-group <your-resource-group> --name hello-azure-spring-boot --query properties.configuration.ingress.fqdn --output tsv
```
11. Open your browser and navigate to `https://<fqdn>/hello` to see the application running in Azure Container Apps.

## Conclusion
This sample application demonstrates how to build a Spring Boot application and deploy it to Azure Container Apps. You can further enhance this application by adding more features or integrating it with other Azure services. Happy coding!