# Render Deployment Configuration
# Generated for PlayBeat Backend

## Service Details
- **Service Name**: playbeat-backend
- **Repository**: https://github.com/annissak3g/custom868-.git
- **Branch**: main
- **Build Command**: cd 2 && npm install --production
- **Start Command**: cd 2 && npm start
- **Plan**: Free (auto-sleeps after 15 min inactivity) or Starter (always active)

---

## Environment Variables

### Core Configuration
```
PORT=3000
NODE_ENV=production
MONGODB_URI=mongodb+srv://admin:<admin>@playbeat.umqpdyx.mongodb.net/?appName=playbeat
FRONTEND_URL=https://custom868.vercel.app
SECRET_KEY=RLTJLDFGLDJFGVC
```

### Stripe (International)
```
STRIPE_PUBLISHABLE_KEY=pk_test_51TMvD1K7C5jIjluKwjpb2ZJzlZoH4I9hxOwbcZkXr15wNvaLLX7wHpfeTw6Eu09O0aZDCpWo6ptHvoQjhloFApJ200lkcdWYVw
STRIPE_SECRET_KEY=[YOUR_SECRET_KEY]
STRIPE_RESTRICTED_KEY=[YOUR_RESTRICTED_KEY]
STRIPE_ACCOUNT_ID=acct_1TMvCGGTlnWXlnXp
```

### Bank Alfalah (Local PKR)
```
ALFAPAY_MERCHANT_ID=197
ALFAPAY_STORE_ID=000001
ALFAPAY_CHANNEL_ID=1002
ALFAPAY_API_URL=https://sandbox.bankalfalah.com/HS/api/HSAPI/HSAPI
ALFAPAY_SETTLEMENT_ACCOUNT=00681011050474
ALFAPAY_SETTLEMENT_TITLE=PLAYBEAT DIGITAL (PRIVATE LIMITED)
```

### Meezan Bank (Local PKR)
```
MEEZAN_IBAN=PK86MEZN0015040115102971
MEEZAN_ACCOUNT_TITLE=PLAYBEAT DIGITAL PRIVATE LIMITED
```

### JazzCash (Local PKR)
```
JAZZCASH_WALLET_NUMBER=03318333368
JAZZCASH_TIMEZONE=Asia/Karachi
```

---

## 🚀 Deployment Steps

### Step 1: Login to Render
1. Visit https://render.com/dashboard
2. Sign in with your account credentials

### Step 2: Create New Web Service
1. Click **"New +"** button (top-left)
2. Select **"Web Service"**
3. Choose **"Connect GitHub"**

### Step 3: Select Repository
1. Search for: `custom868`
2. Click **"Connect"** on `annissak3g/custom868-`
3. Authorize Render to access your GitHub

### Step 4: Configure Service
```
Name:                    playbeat-backend
Environment:             Node
Build Command:           cd 2 && npm install --production
Start Command:           cd 2 && npm start
Instance Type:           Free (or Starter for production)
Auto-Deploy:             Yes (from main branch)
```

### Step 5: Add Environment Variables
Go to **"Environment"** tab and add all variables from above section.

**Important**: Add Stripe secret keys (not in documentation):
- `STRIPE_SECRET_KEY` - From Stripe Dashboard
- `STRIPE_RESTRICTED_KEY` - From Stripe Dashboard

### Step 6: Deploy
Click **"Create Web Service"** and wait for build to complete (2-3 minutes)

---

## ✅ After Deployment

### Test Backend
```bash
curl https://playbeat-backend.onrender.com/api/health
```

Expected response:
```json
{ "status": "ok", "message": "Backend server is running" }
```

### Verify Frontend Connection
Visit: https://custom868.vercel.app

Should load without connection errors.

---

## 📊 Service Status

| Component | URL | Status |
|-----------|-----|--------|
| Frontend | https://custom868.vercel.app | ✅ Deployed |
| Backend | https://playbeat-backend.onrender.com | 🔄 Ready to Deploy |
| Admin Panel | https://custom868.vercel.app/admin | ✅ Ready |
| Admin Payments | https://custom868.vercel.app/admin/payments | ✅ Ready |

---

## 🔗 Useful Links

- **Render Dashboard**: https://render.com/dashboard
- **Render Docs**: https://render.com/docs
- **GitHub Repository**: https://github.com/annissak3g/custom868-
- **Stripe Dashboard**: https://dashboard.stripe.com
- **MongoDB Atlas**: https://cloud.mongodb.com

---

## 💡 Tips

- **Free tier**: Service sleeps after 15 minutes of inactivity
- **Starter plan**: $7/month for always-on service
- **Environment variables**: Can be updated anytime without redeployment
- **Logs**: Monitor in Render dashboard under "Logs"
- **Rollback**: Use GitHub to push changes and Render auto-deploys

---

## 🆘 Troubleshooting

### Service won't start
- Check logs in Render dashboard
- Verify build command completes successfully
- Ensure Node 18+ is available

### Connection refused
- Backend might be sleeping (free tier)
- Check "Events" tab in Render for errors
- Verify PORT=3000 environment variable is set

### Environment variables not applied
- Restart service after adding variables
- Check "Environment" tab - variables must show as set

### MongoDB connection fails
- Verify MONGODB_URI is correct
- Check MongoDB Atlas network access settings
- Ensure IP whitelist includes Render servers

---

## 📝 Your Render API Key

```
rnd_qFP7BdocKLB4izZ7lxUks8fuWlbn
```

Generated for automated deployments (optional).
