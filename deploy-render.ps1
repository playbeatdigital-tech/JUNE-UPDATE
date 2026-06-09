# PlayBeat Backend - Render Deployment Script
# This script deploys the backend to Render using the REST API

param(
    [string]$ApiKey = "rnd_uA4ieARjGF6ca52ECjtneJ85cnZM",
    [string]$RepoUrl = "https://github.com/annissak3g/custom868-.git",
    [string]$ServiceName = "playbeat-backend"
)

Write-Host "🚀 PlayBeat Backend - Render Deployment" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration
$renderApiUrl = "https://api.render.com/v1"
$headers = @{
    "Authorization" = "Bearer $ApiKey"
    "Content-Type"  = "application/json"
}

# Environment Variables
$envVars = @(
    @{
        key   = "PORT"
        value = "3000"
    },
    @{
        key   = "NODE_ENV"
        value = "production"
    },
    @{
        key   = "MONGODB_URI"
        value = "mongodb+srv://admin:<admin>@playbeat.umqpdyx.mongodb.net/?appName=playbeat"
    },
    @{
        key   = "FRONTEND_URL"
        value = "https://custom868.vercel.app"
    },
    @{
        key   = "SECRET_KEY"
        value = "RLTJLDFGLDJFGVC"
    },
    @{
        key   = "STRIPE_PUBLISHABLE_KEY"
        value = "pk_test_51TMvD1K7C5jIjluKwjpb2ZJzlZoH4I9hxOwbcZkXr15wNvaLLX7wHpfeTw6Eu09O0aZDCpWo6ptHvoQjhloFApJ200lkcdWYVw"
    },
    @{
        key   = "STRIPE_SECRET_KEY"
        value = "[SET_IN_RENDER_DASHBOARD]"
    },
    @{
        key   = "STRIPE_RESTRICTED_KEY"
        value = "[SET_IN_RENDER_DASHBOARD]"
    },
    @{
        key   = "STRIPE_ACCOUNT_ID"
        value = "acct_1TMvCGGTlnWXlnXp"
    },
    @{
        key   = "ALFAPAY_MERCHANT_ID"
        value = "197"
    },
    @{
        key   = "ALFAPAY_STORE_ID"
        value = "000001"
    },
    @{
        key   = "ALFAPAY_CHANNEL_ID"
        value = "1002"
    },
    @{
        key   = "ALFAPAY_API_URL"
        value = "https://sandbox.bankalfalah.com/HS/api/HSAPI/HSAPI"
    },
    @{
        key   = "ALFAPAY_SETTLEMENT_ACCOUNT"
        value = "00681011050474"
    },
    @{
        key   = "ALFAPAY_SETTLEMENT_TITLE"
        value = "PLAYBEAT DIGITAL (PRIVATE LIMITED)"
    },
    @{
        key   = "MEEZAN_IBAN"
        value = "PK86MEZN0015040115102971"
    },
    @{
        key   = "MEEZAN_ACCOUNT_TITLE"
        value = "PLAYBEAT DIGITAL PRIVATE LIMITED"
    },
    @{
        key   = "JAZZCASH_WALLET_NUMBER"
        value = "03318333368"
    },
    @{
        key   = "JAZZCASH_TIMEZONE"
        value = "Asia/Karachi"
    }
)

# Build JSON payload for Render
$payload = @{
    name          = $ServiceName
    type          = "web_service"
    environmentId = "static"
    repo          = $RepoUrl
    branch        = "main"
    buildCommand  = "cd 2 && npm install --production"
    startCommand  = "cd 2 && npm start"
    envVars       = $envVars
    plan          = "free"
} | ConvertTo-Json -Depth 10

Write-Host "📋 Deployment Configuration:" -ForegroundColor Yellow
Write-Host "   Service Name: $ServiceName" -ForegroundColor White
Write-Host "   Repository: $RepoUrl" -ForegroundColor White
Write-Host "   Branch: main" -ForegroundColor White
Write-Host "   Build: cd 2; npm install --production" -ForegroundColor White
Write-Host "   Start: cd 2; npm start" -ForegroundColor White
Write-Host "   Environment Variables: $($envVars.Count)" -ForegroundColor White
Write-Host ""

Write-Host "🔐 API Key: $($ApiKey.Substring(0,10))..." -ForegroundColor Green
Write-Host ""

Write-Host "📝 JSON Payload (for reference):" -ForegroundColor Yellow
Write-Host $payload
Write-Host ""

Write-Host "⚠️  NOTE: To complete the deployment:" -ForegroundColor Red
Write-Host "   1. Go to https://render.com/dashboard" -ForegroundColor White
Write-Host "   2. Click 'New +' > 'Web Service'" -ForegroundColor White
Write-Host "   3. Connect GitHub repository: $RepoUrl" -ForegroundColor White
Write-Host "   4. Use configuration from this script" -ForegroundColor White
Write-Host "   5. Add Stripe secret keys in Environment tab" -ForegroundColor White
Write-Host "   6. Click 'Create Web Service'" -ForegroundColor White
Write-Host ""

Write-Host "🎯 After deployment, your backend will be available at:" -ForegroundColor Cyan
Write-Host "   https://playbeat-backend.onrender.com" -ForegroundColor Green
Write-Host ""

# Save configuration to file for reference
$payload | Out-File -FilePath "D:\playbeat\custom868\render-config.json" -Encoding UTF8
Write-Host "✅ Configuration saved to: render-config.json" -ForegroundColor Green
Write-Host ""

Write-Host "📚 Documentation: See RENDER_DEPLOY.md for detailed instructions" -ForegroundColor Cyan
