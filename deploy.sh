#!/bin/bash

APP_NAME="snehapp"
RG="rg_delete"
PLAN="snehplan"
LOCATION="eastasia"

echo "======================================="
echo "Publishing .NET application..."
echo "======================================="

dotnet publish -c Release -o publish

if [ $? -ne 0 ]; then
    echo "Publish failed!"
    exit 1
fi

echo ""
echo "======================================="
echo "Creating ZIP package..."
echo "======================================="

cd publish || exit

powershell Compress-Archive -Path * -DestinationPath ../app.zip -Force

cd ..

if [ ! -f "app.zip" ]; then
    echo "ZIP creation failed!"
    exit 1
fi

echo ""
echo "======================================="
echo "Creating Resource Group..."
echo "======================================="

az group create \
  --name $RG \
  --location $LOCATION

echo ""
echo "======================================="
echo "Creating App Service Plan..."
echo "======================================="

az appservice plan create \
  --name $PLAN \
  --resource-group $RG \
  --sku S1 \
  --is-linux

echo ""
echo "======================================="
echo "Creating Web App..."
echo "======================================="

az webapp create \
  --name $APP_NAME \
  --resource-group $RG \
  --plan $PLAN \
  --runtime "DOTNETCORE:9.0"

echo ""
echo "======================================="
echo "Deploying ZIP package..."
echo "======================================="

az webapp deploy \
  --name $APP_NAME \
  --resource-group $RG \
  --src-path app.zip \
  --type zip

echo ""
echo "======================================="
echo "Deployment completed successfully!"
echo "======================================="
echo ""
echo "App URL:"
echo "https://$APP_NAME.azurewebsites.net"
