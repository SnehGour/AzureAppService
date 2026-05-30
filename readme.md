# Azure App Service Practice

## 1. Create App Service and Deploy (From Scratch)

### Create Resource Group

```bash
az group create \
  -n rg_delete \
  -l centralindia
```

### Create App Service Plan

```bash
az appservice plan create \
  -n snehPlan \
  -g rg_delete \
  --sku B1 \
  --is-linux
```

### Create Web App

```bash
az webapp create \
  -n snehApp \
  -g rg_delete \
  -p snehPlan \
  --runtime "DOTNETCORE:9.0"
```

### Publish Application

```bash
dotnet publish -c Release -o publish
```

### Create Deployment Package

```bash
cd publish
zip -r ../app.zip .
```

### Deploy Application

```bash
az webapp deploy \
  -n snehApp \
  -g rg_delete \
  --src-path "../app.zip" \
  --type zip
```

### Configure Startup Command (Linux App Service)

```bash
az webapp config set \
  -n snehApp \
  -g rg_delete \
  --startup-file "dotnet AppServicePractice.dll"
```

### Restart Application

```bash
az webapp restart \
  -n snehApp \
  -g rg_delete
```

### Browse Application

```bash
az webapp browse \
  -n snehApp \
  -g rg_delete
```

---

## 2. Deploy Using az webapp up

This command creates the required infrastructure and deploys the application in a single step.

### From Project Root

```bash
az webapp up \
  -n snehApp \
  -g rg_delete \
  --runtime "DOTNETCORE:9.0" \
  --location centralindia
```

### Useful Cleanup Command

```bash
az group delete \
  -n rg_delete \
  -y
```

---

## 3. Restore Infrastructure Using ARM Template

ARM templates for this project are located in:

```text
/ARM
```

### Validate Template

```bash
az deployment group validate \
  -g rg_delete \
  --template-file ARM/rg_delete.json
```

### What-If Deployment

```bash
az deployment group what-if \
  -g rg_delete \
  --template-file ARM/rg_delete.json
```

### Deploy Infrastructure

```bash
az deployment group create \
  -g rg_delete \
  --template-file ARM/rg_delete.json
```

### Verify Resources

```bash
az resource list \
  -g rg_delete \
  -o table
```

---

## Useful Commands

### List Web Apps

```bash
az webapp list -o table
```

### List App Service Plans

```bash
az appservice plan list -o table
```

### Stream Logs

```bash
az webapp log tail \
  -n snehApp \
  -g rg_delete
```

### Show Runtime

```bash
az webapp config show \
  -n snehApp \
  -g rg_delete \
  --query linuxFxVersion
```

### Restart App

```bash
az webapp restart \
  -n snehApp \
  -g rg_delete
```
