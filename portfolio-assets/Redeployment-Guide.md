# Azure MERN Ecommerce - Redeployment Guide

## Purpose

This guide describes the steps required to redeploy the Azure MERN Ecommerce Project after the infrastructure has been destroyed.

---

# 1. Infrastructure Deployment

Open:

```powershell
F:\ecomerce_azure\ecommerce-infrastructure\terraform
```

Run:

```powershell
terraform init
```

```powershell
terraform validate
```

```powershell
terraform plan
```

```powershell
terraform apply
```

Type:

```text
yes
```

Wait for deployment to complete.

---

# 2. Verify Azure Resources

Open Azure Portal.

Verify:

```text
rg-ecommerce-dev
```

contains:

```text
VM
VNet
Subnet
Network Security Group
Public IP
Storage Account
```

---

# 3. Connect to the VM

Retrieve Public IP:

```powershell
az vm list -d --output table
```

Connect:

```powershell
ssh azureuser@<PUBLIC-IP>
```

---

# 4. Install Docker

```bash
sudo apt update
```

```bash
sudo apt install -y docker.io
```

```bash
sudo systemctl enable docker
```

```bash
sudo systemctl start docker
```

Verify:

```bash
docker --version
```

---

# 5. Download Application

```bash
git clone https://github.com/chrisegan22/ecommerce.git
```

---

# 6. Deploy Frontend

```bash
cd ecommerce/frontend
```

```bash
sudo docker build -t ecommerce-frontend .
```

```bash
sudo docker run -d -p 80:80 --name ecommerce-app ecommerce-frontend
```

Verify:

```bash
sudo docker ps
```

---

# 7. Install Node.js

```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
```

```bash
sudo apt install -y nodejs
```

Verify:

```bash
node --version
```

```bash
npm --version
```

---

# 8. Configure MongoDB Atlas

Create:

```bash
~/ecommerce/backend/.env
```

Contents:

```env
MONGODB_URI=<MONGODB_ATLAS_CONNECTION_STRING>
PORT=8080
JWT_SECRET=<JWT_SECRET>
```

Ensure Atlas Network Access allows:

```text
0.0.0.0/0
```

or the VM IP.

---

# 9. Deploy Backend

```bash
cd ~/ecommerce/backend
```

```bash
npm install
```

```bash
npm start
```

Expected:

```text
MERN server is listening on port 8080...
```

---

# 10. Azure Network Security Group

Verify inbound rules:

```text
22   SSH
80   HTTP
443  HTTPS
8080 Backend API
```

---

# 11. Verify Backend

On VM:

```bash
curl http://localhost:8080/ping
```

Expected:

```text
PONG back at you...
```

---

# 12. Verify Application

Open:

```text
http://<PUBLIC-IP>
```

Test:

✅ Sign Up

✅ Login

✅ Search

✅ Categories

✅ Cart

✅ Checkout

✅ Order History

---

# Destroy Infrastructure

When finished:

```powershell
terraform destroy
```

Type:

```text
yes
```

Verify cleanup:

```powershell
az group list --output table
```

Only:

```text
NetworkWatcherRG
```

should remain.

---

# Repositories

Application:

https://github.com/chrisegan22/ecommerce

Infrastructure:

https://github.com/chrisegan22/ecommerce-infrastructure