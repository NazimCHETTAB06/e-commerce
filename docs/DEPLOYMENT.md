# 🚀 Deployment Guide

Complete deployment guide for the E-Commerce Platform across multiple cloud providers.

## Table of Contents

- [Local Development](#local-development)
- [Docker Setup](#docker-setup)
- [Frontend Deployment (Vercel)](#frontend-deployment-vercel)
- [Backend Deployment (Render/Railway)](#backend-deployment)
- [Database Setup](#database-setup)
- [Production Checklist](#production-checklist)

---

## Local Development

### Prerequisites

- Node.js 20+
- Docker & Docker Compose
- PostgreSQL 16 (or use Docker)
- Python 3.11 (for ML module)

### Quick Setup

```bash
# Clone and install
git clone <your-repo>
cd e-commerce

# Windows
setup.bat

# Linux/Mac
bash setup.sh
```

### Start Services

```bash
# Start all services (PostgreSQL, Backend, Frontend)
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

### Initialize Database

```bash
# Run migrations
docker-compose exec backend npx prisma migrate dev

# Seed test data
docker-compose exec backend npx prisma db seed

# Access database
docker-compose exec postgres psql -U postgres -d ecommerce_db
```

### Access Points

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **pgAdmin**: http://localhost:5050 (user: admin@admin.com, pass: admin)
- **API Docs**: http://localhost:5000/api-docs (when Swagger added)

---

## Docker Setup

### Development Deployment

```bash
# Build and start services
docker-compose up -d --build

# Verify running containers
docker ps

# View container logs
docker logs <container-name>
```

### Production Deployment

```bash
# Use production compose file
docker-compose -f docker-compose.prod.yml up -d

# Apply migrations in production
docker-compose -f docker-compose.prod.yml exec backend npx prisma migrate deploy
```

### Docker Troubleshooting

```bash
# Clean rebuild
docker-compose down -v
docker-compose up -d --build

# Restart specific service
docker-compose restart backend

# Execute commands in container
docker-compose exec backend npm run build
docker-compose exec frontend npm run build
```

---

## Frontend Deployment (Vercel)

### Prerequisites

- Vercel account (https://vercel.com)
- GitHub repository connected
- Environment variables configured

### Step 1: Connect GitHub Repository

1. Go to https://vercel.com/new
2. Click "Import Project"
3. Select your GitHub repository
4. Vercel auto-detects Next.js configuration

### Step 2: Configure Environment Variables

In Vercel Dashboard → Settings → Environment Variables:

```env
NEXT_PUBLIC_API_URL=https://your-api.com/api
NEXT_PUBLIC_STRIPE_KEY=pk_live_...
```

### Step 3: Deploy

```bash
# Deploy from CLI
npm install -g vercel
vercel

# Or push to main branch (auto-deploy if configured)
git push origin main
```

### Step 4: Custom Domain

1. Vercel Dashboard → Settings → Domains
2. Add your custom domain
3. Update DNS records with provided values

### Vercel Configuration (vercel.json)

```json
{
  "buildCommand": "npm run build",
  "outputDirectory": ".next",
  "env": {
    "NEXT_PUBLIC_API_URL": "@api_url"
  }
}
```

---

## Backend Deployment

### Option A: Render

#### Step 1: Connect Repository

1. Go to https://render.com
2. Click "New Web Service"
3. Connect your GitHub repository
4. Select the `apps/backend` directory

#### Step 2: Configure Service

- **Build Command**: `npm install && npm run build`
- **Start Command**: `npm start`
- **Environment**: Node 20
- **Instance**: Standard (2 GB RAM minimum)

#### Step 3: Set Environment Variables

```env
DATABASE_URL=postgresql://user:password@host:5432/ecommerce_db
NODE_ENV=production
JWT_SECRET=your_secure_secret_key
CORS_ORIGIN=https://your-frontend.vercel.app
```

#### Step 4: Connect PostgreSQL

1. Create PostgreSQL database on Render
2. Copy connection string
3. Add to `DATABASE_URL` environment variable

#### Step 5: Run Migrations

```bash
# SSH into Render service
# Run migrations
npm run migrate:prod
npm run seed
```

### Option B: Railway

#### Step 1: Connect Repository

1. Go to https://railway.app
2. Click "New Project"
3. Select "Deploy from GitHub"
4. Choose your repository

#### Step 2: Add PostgreSQL

1. In Railway Dashboard → Add Service → PostgreSQL
2. Copy connection string

#### Step 3: Configure Backend

- Set root directory: `/apps/backend`
- Build command: `npm install && npm run build`
- Start command: `npm start`

#### Step 4: Environment Variables

Same as Render deployment above.

### Option C: Heroku

```bash
# Install Heroku CLI
npm install -g heroku

# Login
heroku login

# Create app
heroku create your-app-name

# Add PostgreSQL
heroku addons:create heroku-postgresql:standard-0

# Set environment
heroku config:set NODE_ENV=production
heroku config:set JWT_SECRET=your_secret

# Deploy
git subtree push --prefix apps/backend heroku main

# Run migrations
heroku run npm run migrate:prod
```

---

## Database Setup

### PostgreSQL on Cloud

#### AWS RDS

1. Go to AWS RDS Console
2. Create PostgreSQL instance (version 16)
3. Copy endpoint: `your-db.xxxxx.amazonaws.com`
4. Create database: `ecommerce_db`
5. Connection string:

```
postgresql://username:password@your-db.xxxxx.amazonaws.com:5432/ecommerce_db
```

#### Render PostgreSQL

1. Create PostgreSQL instance on Render
2. Copy internal and external URLs
3. Use for production and development

#### Supabase (PostgreSQL + Auth)

```bash
# Create project at https://supabase.com
# Copy connection string
export DATABASE_URL="postgresql://..."

# Run migrations
npx prisma migrate deploy
```

### Database Backups

```bash
# Backup local database
pg_dump -h localhost -U postgres ecommerce_db > backup.sql

# Restore
psql -h localhost -U postgres ecommerce_db < backup.sql

# AWS RDS automatic backups (handled by AWS)
# Supabase automatic backups (handled by Supabase)
```

---

## Production Checklist

### Security

- [ ] Change all default passwords
- [ ] Enable HTTPS only
- [ ] Configure CORS properly
- [ ] Set secure JWT_SECRET (min 32 chars)
- [ ] Enable HTTPS in frontend API calls
- [ ] Restrict database access by IP
- [ ] Enable database backups
- [ ] Set up monitoring and alerting
- [ ] Use environment variables (never hardcode secrets)
- [ ] Enable rate limiting on API
- [ ] Set up Web Application Firewall (WAF)

### Performance

- [ ] Enable Redis caching (optional)
- [ ] Configure CDN for static assets
- [ ] Enable gzip compression
- [ ] Optimize database indexes
- [ ] Set up database connection pooling
- [ ] Enable image optimization (Next.js does this)
- [ ] Configure monitoring (DataDog, New Relic, etc.)

### Monitoring & Logging

- [ ] Configure centralized logging (LogRocket, Sentry)
- [ ] Set up error tracking (Sentry)
- [ ] Enable performance monitoring
- [ ] Set up uptime monitoring (UptimeRobot)
- [ ] Configure alerts for errors
- [ ] Set up database monitoring

### API Configuration

- [ ] Add API rate limiting
- [ ] Configure request validation
- [ ] Enable CORS for frontend domain
- [ ] Set up API versioning
- [ ] Configure pagination defaults
- [ ] Add request logging
- [ ] Set up health check endpoint

### Frontend Configuration

- [ ] Configure Stripe in production mode
- [ ] Set analytics (Google Analytics, Mixpanel)
- [ ] Configure error tracking (Sentry)
- [ ] Set up monitoring (LogRocket)
- [ ] Test all payment flows
- [ ] Verify all API integrations

### Database Configuration

- [ ] Run all migrations
- [ ] Verify indexes on foreign keys
- [ ] Set up automated backups
- [ ] Test backup restoration
- [ ] Configure connection pooling
- [ ] Monitor query performance
- [ ] Set up replication (optional)

### DevOps

- [ ] Set up CI/CD pipeline (GitHub Actions)
- [ ] Configure environment-specific builds
- [ ] Set up staging environment
- [ ] Enable auto-scaling (if applicable)
- [ ] Configure load balancing
- [ ] Set up health checks
- [ ] Enable automatic rollback on failure

### Testing

- [ ] Run full test suite
- [ ] Verify all API endpoints
- [ ] Test payment flows (use Stripe test mode)
- [ ] Test user authentication
- [ ] Verify database consistency
- [ ] Load test critical endpoints
- [ ] Security testing (OWASP Top 10)

---

## Deployment Scripts

### Automated Backend Deployment (Bash)

```bash
#!/bin/bash
# scripts/deploy.sh

set -e

echo "🚀 Starting deployment..."

# Build backend
cd apps/backend
npm install
npm run build

# Run database migrations
export DATABASE_URL=$PROD_DATABASE_URL
npx prisma migrate deploy

# Start backend
npm start

echo "✅ Backend deployed successfully!"
```

### Run Deployment Script

```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh
```

---

## Rollback Procedures

### Vercel Rollback

1. Vercel Dashboard → Deployments
2. Find previous deployment
3. Click "Redeploy"

### Render/Railway Rollback

1. Service Dashboard → Deployments
2. Select previous deployment
3. Click "Deploy"

### Database Rollback

```bash
# Rollback last migration
npx prisma migrate resolve --rolled-back <migration_name>

# Restore from backup
psql -h localhost ecommerce_db < backup.sql
```

---

## Monitoring & Maintenance

### Health Checks

```bash
# Frontend
curl https://your-frontend.com/

# Backend
curl https://your-api.com/health

# Database
SELECT 1; -- in psql
```

### View Logs

**Vercel Frontend**:
```bash
vercel logs
```

**Render Backend**:
```bash
# Via Render dashboard → Logs
```

**Railway Backend**:
```bash
# Via Railway dashboard → Logs
```

### Performance Monitoring

- **Frontend**: Vercel Analytics, Web Vitals
- **Backend**: PM2 Monitoring, Application Performance Monitoring (APM)
- **Database**: Query logs, slow query logs

---

## Common Issues

### Database Connection Issues

```bash
# Test connection
export DATABASE_URL="postgresql://..."
npx prisma db push

# Check migration status
npx prisma migrate status
```

### Frontend API Connection Issues

1. Verify `NEXT_PUBLIC_API_URL` is set correctly
2. Check CORS configuration in backend
3. Verify SSL certificates
4. Check network connectivity

### Build Failures

```bash
# Clear build cache
rm -rf .next dist node_modules
npm install
npm run build

# Check for TypeScript errors
npm run type-check
```

### Deployment Timeouts

- Increase timeout limits in CI/CD pipeline
- Optimize build process
- Pre-compile TypeScript
- Use build caching

---

## Support & Resources

- **Vercel Docs**: https://vercel.com/docs
- **Render Docs**: https://render.com/docs
- **Railway Docs**: https://docs.railway.app
- **Prisma Docs**: https://www.prisma.io/docs
- **Next.js Docs**: https://nextjs.org/docs

---

**Last Updated**: December 2024
**Maintainer**: CHETTAB Nazim


