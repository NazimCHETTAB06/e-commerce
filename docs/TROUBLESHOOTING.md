# 🔧 Troubleshooting Guide

Common issues and solutions for the E-Commerce Platform.

## Table of Contents

- [Installation Issues](#installation-issues)
- [Docker Issues](#docker-issues)
- [Database Issues](#database-issues)
- [Backend Issues](#backend-issues)
- [Frontend Issues](#frontend-issues)
- [Authentication Issues](#authentication-issues)
- [Payment Issues](#payment-issues)
- [Performance Issues](#performance-issues)
- [Deployment Issues](#deployment-issues)

---

## Installation Issues

### npm install fails with permission denied

**Problem**: `npm ERR! Error: EACCES: permission denied`

**Solutions**:

```bash
# Option 1: Fix npm permissions (Linux/Mac)
mkdir ~/.npm-global
npm config set prefix '~/.npm-global'
export PATH=~/.npm-global/bin:$PATH

# Option 2: Use sudo (not recommended)
sudo npm install

# Option 3: Clear npm cache
npm cache clean --force
npm install
```

### Node version mismatch

**Problem**: `You are using Node vX.X.X but the project requires vX.X.X`

**Solution**:

```bash
# Check current Node version
node --version

# Install Node 20 via nvm (Node Version Manager)
nvm install 20
nvm use 20

# Or update Node manually from nodejs.org
```

### Dependencies installation timeout

**Problem**: `npm ERR! code ETIMEDOUT`

**Solutions**:

```bash
# Increase timeout
npm install --timeout=600000

# Use different registry
npm config set registry https://registry.npmjs.org/

# Clear cache and retry
npm cache clean --force
npm install
```

### Python package installation fails

**Problem**: `pip install -r requirements.txt` fails

**Solutions**:

```bash
# Check Python version
python --version  # Should be 3.11+

# Upgrade pip
pip install --upgrade pip

# Install with system-level dependencies
pip install --user -r apps/ml/requirements.txt

# For Windows, use virtualenv
python -m venv venv
.\venv\Scripts\activate
pip install -r apps/ml/requirements.txt
```

---

## Docker Issues

### Docker daemon not running

**Problem**: `Cannot connect to Docker daemon`

**Solutions**:

```bash
# Windows: Start Docker Desktop
# macOS: Open Docker.app from Applications
# Linux: Start Docker service
sudo systemctl start docker

# Verify Docker is running
docker ps
```

### Port already in use

**Problem**: `Port 3000 is already allocated` or `Port 5000 is already allocated`

**Solutions**:

```bash
# Find process using port (macOS/Linux)
lsof -i :3000
lsof -i :5000

# Find process using port (Windows)
netstat -ano | findstr :3000
Get-Process -Id (Get-NetTCPConnection -LocalPort 3000).OwningProcess

# Kill process
kill -9 <PID>          # macOS/Linux
taskkill /PID <PID>    # Windows

# Or change port in docker-compose.yml
# Change ports: ["8000:5000"] for backend
# Change ports: ["3001:3000"] for frontend
```

### Docker image build fails

**Problem**: `Error building image` or `Dockerfile not found`

**Solutions**:

```bash
# Clean Docker system
docker system prune -a

# Rebuild images
docker-compose down
docker-compose build --no-cache

# Check Dockerfile exists
ls -la apps/backend/Dockerfile
ls -la apps/frontend/Dockerfile
```

### Docker Compose services not starting

**Problem**: `ERROR: Service definition error` or container exits immediately

**Solutions**:

```bash
# Check logs
docker-compose logs backend
docker-compose logs frontend
docker-compose logs postgres

# Verify docker-compose.yml syntax
docker-compose config

# Check environment variables
cat .env

# Rebuild and restart
docker-compose down -v
docker-compose up -d --build

# Check container status
docker ps -a
docker inspect <container_name>
```

### Out of disk space

**Problem**: `Error response from daemon: write error: no space left on device`

**Solutions**:

```bash
# Remove unused Docker resources
docker system prune -a --volumes

# Check disk usage
df -h

# Remove specific images
docker rmi <image_name>
```

---

## Database Issues

### PostgreSQL connection refused

**Problem**: `Error: connect ECONNREFUSED 127.0.0.1:5432`

**Solutions**:

```bash
# Verify PostgreSQL is running in Docker
docker-compose ps postgres

# Check if PostgreSQL is accessible
docker-compose exec postgres psql -U postgres -c "SELECT 1"

# Check connection string in .env
cat .env | grep DATABASE_URL

# Restart PostgreSQL
docker-compose restart postgres
```

### Database migration fails

**Problem**: `Error: Migration failed` or `Prisma migration error`

**Solutions**:

```bash
# Check migration status
docker-compose exec backend npx prisma migrate status

# View recent migrations
docker-compose exec backend npx prisma migrate list

# Reset database (⚠️ WARNING: deletes all data)
docker-compose exec backend npx prisma migrate reset

# Manually rollback migration
docker-compose exec backend npx prisma migrate resolve --rolled-back <migration_name>

# Check database schema
docker-compose exec postgres psql -U postgres -d ecommerce_db -c "\dt"
```

### Seed data fails

**Problem**: `Error running seed` or `Seed failed`

**Solutions**:

```bash
# Check seed script
cat apps/backend/prisma/seed.ts

# Run seed manually with verbose output
docker-compose exec backend npx prisma db seed

# Reset and re-seed
docker-compose exec backend npx prisma migrate reset
docker-compose exec backend npx prisma db seed

# Check for duplicate data
docker-compose exec postgres psql -U postgres -d ecommerce_db
SELECT COUNT(*) FROM "User";
```

### Database size growing too large

**Problem**: Database is consuming too much disk space

**Solutions**:

```bash
# Check database size
docker-compose exec postgres psql -U postgres -d ecommerce_db -c "SELECT pg_size_pretty(pg_database_size('ecommerce_db'));"

# Find largest tables
docker-compose exec postgres psql -U postgres -d ecommerce_db -c "SELECT schemaname, tablename, pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) FROM pg_tables ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC LIMIT 10;"

# Vacuum database
docker-compose exec postgres psql -U postgres -d ecommerce_db -c "VACUUM ANALYZE;"

# Delete old logs/records
# Implement cleanup scripts in backend cron jobs
```

---

## Backend Issues

### Backend service fails to start

**Problem**: `Backend container exits immediately` or `Cannot start backend`

**Solutions**:

```bash
# Check backend logs
docker-compose logs backend

# Check for TypeScript errors
docker-compose exec backend npm run build

# Verify all dependencies are installed
docker-compose exec backend npm install

# Check environment variables
docker-compose exec backend env | grep DATABASE_URL
docker-compose exec backend env | grep JWT_SECRET

# Rebuild backend service
docker-compose restart backend
```

### API endpoints return 404

**Problem**: `Cannot GET /api/products`

**Solutions**:

```bash
# Verify backend is running
curl http://localhost:5000/api/products

# Check backend logs for routing errors
docker-compose logs backend

# Verify routes are registered
# Check apps/backend/src/routes/*.ts files

# Restart backend
docker-compose restart backend

# Check if backend is listening on correct port
docker-compose port backend 5000
```

### CORS errors in frontend

**Problem**: `Access to XMLHttpRequest blocked by CORS policy`

**Solutions**:

```bash
# Check CORS configuration in backend
# File: apps/backend/src/index.ts

# Verify CORS origin matches frontend URL
# Should be: http://localhost:3000 (dev) or https://your-frontend.com (prod)

# Restart backend after CORS changes
docker-compose restart backend

# Check browser console for exact error
# Should show which origin is blocked
```

### Prisma client errors

**Problem**: `PrismaClientInitializationError` or `Cannot find module '@prisma/client'`

**Solutions**:

```bash
# Regenerate Prisma client
docker-compose exec backend npx prisma generate

# Clear Prisma cache
docker-compose exec backend rm -rf node_modules/.prisma

# Reinstall dependencies
docker-compose exec backend npm install

# Restart backend
docker-compose restart backend
```

### JWT token validation fails

**Problem**: `Invalid token` or `JsonWebTokenError`

**Solutions**:

```bash
# Verify JWT_SECRET in .env
cat .env | grep JWT_SECRET

# Ensure JWT_SECRET is set and consistent
# Should be same across all backend instances

# Check token expiration
# Token expiration set in apps/backend/src/utils/jwt.ts (default: 7 days)

# Verify token format in Authorization header
# Should be: "Bearer <token>" (with space)

# Test JWT manually
# Use jwt.io to decode token
```

### Rate limiting triggered

**Problem**: `Too many requests` or `429 Too Many Requests`

**Solutions**:

```bash
# Wait for rate limit window to expire
# Default: 100 requests per 15 minutes

# Or change rate limiting in backend
# File: apps/backend/src/middleware/rateLimit.ts

# For testing, disable rate limiting temporarily
# Check .env for RATE_LIMIT_ENABLED setting

# Implement caching to reduce requests
# Use Redis or in-memory cache
```

---

## Frontend Issues

### Frontend won't load

**Problem**: Blank page or `Error: Cannot find module`

**Solutions**:

```bash
# Check frontend logs
docker-compose logs frontend

# Clear Next.js cache
docker-compose exec frontend rm -rf .next node_modules
docker-compose exec frontend npm install

# Rebuild frontend
docker-compose restart frontend

# Check if frontend is running on correct port
docker-compose port frontend 3000
```

### API calls return 404

**Problem**: `Cannot GET /api/products` from frontend

**Solutions**:

```bash
# Check NEXT_PUBLIC_API_URL in .env
cat .env | grep NEXT_PUBLIC_API_URL

# Should point to backend: http://localhost:5000 (dev) or https://your-api.com (prod)

# Verify backend is accessible
curl http://localhost:5000/api/products

# Check Network tab in browser DevTools
# Should see request to correct backend URL

# Rebuild frontend to apply environment changes
docker-compose restart frontend
```

### Image loading fails

**Problem**: Broken image icons or `Image optimization failed`

**Solutions**:

```bash
# Verify image URLs in database
docker-compose exec postgres psql -U postgres -d ecommerce_db
SELECT id, name, image FROM "Product" LIMIT 5;

# Check Next.js image configuration
# File: apps/frontend/next.config.js

# Ensure image domains are configured
# Add domains for external image sources

# Check image file exists
# Images should be in public/ or CDN

# Use <Image> component from Next.js (not <img>)
```

### TypeScript errors in frontend

**Problem**: Type errors in VS Code or build fails

**Solutions**:

```bash
# Check TypeScript configuration
cat apps/frontend/tsconfig.json

# Run type check
docker-compose exec frontend npm run type-check

# Clear TypeScript cache
docker-compose exec frontend rm -rf node_modules/.cache

# Regenerate types
docker-compose exec frontend npm install

# Check for missing types
# May need: npm install --save-dev @types/package-name
```

### Zustand store not persisting

**Problem**: Cart state lost on page refresh

**Solutions**:

```bash
# Verify localStorage implementation
# File: apps/frontend/src/stores/cart.ts

# Check browser DevTools Application tab
# localStorage should contain persisted state

# Check browser privacy settings
# Some browsers restrict localStorage

# Try clearing browser cache
# DevTools > Network > "Disable cache" checkbox

# Verify Zustand persist middleware is configured
// Example:
// persist((set) => ({...}), {
//   name: 'cart-storage',
// })
```

### Styling not applied

**Problem**: Tailwind CSS classes not working

**Solutions**:

```bash
# Check Tailwind configuration
cat apps/frontend/tailwind.config.ts

# Verify CSS import in layout
# Should have: import '@/globals.css'

# Check content paths in tailwind.config.ts
// Should include:
// content: [
//   './src/app/**/*.{js,ts,jsx,tsx}',
//   './src/components/**/*.{js,ts,jsx,tsx}',
// ]

# Clear build cache
docker-compose exec frontend rm -rf .next

# Restart frontend
docker-compose restart frontend

# Check CSS file exists
ls apps/frontend/src/globals.css
```

---

## Authentication Issues

### Login returns invalid credentials

**Problem**: `Invalid credentials` even with correct password

**Solutions**:

```bash
# Verify user exists in database
docker-compose exec postgres psql -U postgres -d ecommerce_db
SELECT id, email FROM "User" WHERE email = 'user@example.com';

# Check password hashing
# Backend should hash with bcryptjs
# Never store plain text passwords

# Test login endpoint manually
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"SecurePass123!"}'

# Check for typos in credentials
# Email and password are case-sensitive
```

### Token expiration issues

**Problem**: `Unauthorized` or `Token expired` errors

**Solutions**:

```bash
# Check token expiration time
# File: apps/backend/src/utils/jwt.ts
// Default: expiresIn: '7d'

# Extend token expiration if needed
// Change to: expiresIn: '30d'

# Implement token refresh mechanism
// Add POST /auth/refresh endpoint

# Clear localStorage and login again
// Browser DevTools > Application > localStorage > Clear All

# Check system time on server
// Token may be invalid if server time is wrong
// Use: date command to check time
```

### Register fails with validation error

**Problem**: `Validation error` on registration

**Solutions**:

```bash
# Check validation requirements
# File: apps/backend/src/schemas/validation.ts

# Email requirements:
// - Valid email format (example@domain.com)
// - Unique (not already registered)

# Password requirements:
// - Minimum 8 characters
// - Must contain: uppercase, lowercase, number, special character (!@#$%^&*)

# Example valid password: SecurePass123!

# Test registration manually
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email":"newuser@example.com",
    "password":"SecurePass123!",
    "firstName":"John",
    "lastName":"Doe"
  }'
```

### Session/token stored incorrectly

**Problem**: Token not persisted or lost on refresh

**Solutions**:

```bash
# Verify token storage in authStore
// File: apps/frontend/src/stores/auth.ts

// Should use localStorage:
// const useAuthStore = create<AuthState>(
//   (set) => ({
//     token: localStorage.getItem('token') || '',
//     setToken: (token) => {
//       localStorage.setItem('token', token);
//       set({ token });
//     },
//   })
// );

# Check localStorage in DevTools
// Application > Storage > Local Storage > http://localhost:3000

# Verify token is sent in API requests
// Should be in Authorization header:
// Authorization: Bearer <token>

# Check CORS headers allow authorization
// Backend should allow Authorization header
```

---

## Payment Issues

### Stripe key error

**Problem**: `Invalid Stripe key` or `Stripe key not found`

**Solutions**:

```bash
# Verify Stripe keys in .env
cat .env | grep STRIPE

# Should have:
# STRIPE_SECRET_KEY=sk_test_...
# NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_...

# Never commit secret keys to git
# Use .env for local, environment variables for production

# Get keys from Stripe Dashboard
// https://dashboard.stripe.com/apikeys

# Restart services after updating keys
docker-compose restart backend frontend

# Test Stripe connection
curl -u sk_test_YOUR_KEY: https://api.stripe.com/v1/charges
```

### Payment intent creation fails

**Problem**: `Failed to create payment intent`

**Solutions**:

```bash
# Check Stripe API endpoint
// File: apps/backend/src/controllers/payment.controller.ts

// Should use:
// stripe.paymentIntents.create({...})

# Verify Stripe is installed
docker-compose exec backend npm list stripe

# Test payment endpoint
curl -X POST http://localhost:5000/api/payments/intent \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{"orderId":"order_123","amount":2822.97}'

# Check Stripe Dashboard for logs
// https://dashboard.stripe.com/logs

# Verify webhook is configured
// https://dashboard.stripe.com/webhooks
```

### Webhook not received

**Problem**: Order not updated after payment

**Solutions**:

```bash
# Verify webhook URL in Stripe Dashboard
// https://dashboard.stripe.com/webhooks

// Should be: https://your-api.com/api/webhooks/stripe

# Check webhook signing secret
// File: .env
// STRIPE_WEBHOOK_SECRET=whsec_...

# Get webhook secret from Stripe Dashboard
// Webhooks > Signing secret > Reveal

# Test webhook locally with Stripe CLI
stripe listen --forward-to localhost:5000/api/webhooks/stripe

# Check webhook logs in backend
docker-compose logs backend | grep webhook

# Verify webhook handler is implemented
// File: apps/backend/src/routes/webhook.routes.ts
```

---

## Performance Issues

### Backend responding slowly

**Problem**: API requests taking > 1 second

**Solutions**:

```bash
# Check database query performance
docker-compose exec backend npm run migrate:dev

# Enable query logging
// Set DEBUG=prisma:client in .env

# Optimize slow queries
// Add database indexes on frequently filtered fields

# Implement caching
// Use Redis for frequent queries

# Check server resources
docker stats

# Monitor backend performance
// Add APM tool: DataDog, New Relic, etc.
```

### Frontend loading slowly

**Problem**: Page takes > 3 seconds to load

**Solutions**:

```bash
# Audit with Lighthouse
// Chrome DevTools > Lighthouse > Analyze page load

# Check bundle size
docker-compose exec frontend npm run build
docker-compose exec frontend npx next-bundle-analyzer

# Optimize images
// Use Next.js <Image> component
// Compress images before upload

# Lazy load components
// Use React.lazy() and Suspense

# Enable incremental static regeneration
// Use getStaticProps with revalidate

# Minimize JavaScript
// Remove unused dependencies
// Tree-shake unused exports
```

### Database slow queries

**Problem**: Database queries taking too long

**Solutions**:

```bash
# Enable slow query log
docker-compose exec postgres psql -U postgres -d ecommerce_db
ALTER SYSTEM SET log_min_duration_statement = 1000;
SELECT pg_reload_conf();

# Analyze query performance
EXPLAIN ANALYZE SELECT * FROM "Product" WHERE price > 100;

# Add missing indexes
CREATE INDEX idx_product_price ON "Product"(price);
CREATE INDEX idx_order_status ON "Order"(status);

# Optimize JOIN queries
// Use Prisma include/select for efficient queries

# Increase connection pool
// docker-compose.yml: max 20-50 connections

# Monitor database size
SELECT pg_database.datname,
  pg_size_pretty(pg_database_size(pg_database.datname))
FROM pg_database
ORDER BY pg_database_size(pg_database.datname) DESC;
```

---

## Deployment Issues

### Vercel deployment fails

**Problem**: Build fails on Vercel

**Solutions**:

```bash
# Check build logs in Vercel Dashboard
// Deployments > Failed deployment > Logs

# Common issues:
// - Environment variables not set
// - TypeScript errors
// - Missing dependencies
// - API endpoint incorrect

# Set environment variables
// Vercel Dashboard > Settings > Environment Variables

# Verify API endpoint
// NEXT_PUBLIC_API_URL=https://your-api.com/api

# Test locally first
npm run build
npm start

# Check for hardcoded localhost
// Search codebase for "localhost"
grep -r "localhost" apps/frontend/src/
```

### Render/Railway deployment fails

**Problem**: Backend fails to deploy

**Solutions**:

```bash
# Check deployment logs
// Render/Railway Dashboard > Logs

# Verify Dockerfile exists
ls apps/backend/Dockerfile

# Check build command
// Should be: npm install && npm run build

# Verify start command
// Should be: npm start

# Test Docker build locally
docker build -f apps/backend/Dockerfile -t backend:latest apps/backend

# Check for missing environment variables
// Set DATABASE_URL, JWT_SECRET, etc.

# Verify root directory is correct
// Should be: /apps/backend (not just backend)
```

### Database migration fails in production

**Problem**: Prisma migrate fails during deployment

**Solutions**:

```bash
# Use migrate deploy instead of dev
// npm run migrate:prod
// npx prisma migrate deploy

# Test migrations locally first
docker-compose exec backend npx prisma migrate status

# Create backup before migrating
// Backup database before deployment

# Roll back if needed
// npx prisma migrate resolve --rolled-back <migration_name>

# Verify migration files exist
ls apps/backend/prisma/migrations/*/migration.sql
```

### Memory limit exceeded

**Problem**: Application crashes with out-of-memory error

**Solutions**:

```bash
# Increase memory limit
// Render: Standard 2GB -> Standard 4GB
// Railway: Increase allocated memory
// Heroku: Upgrade dyno type

# Profile memory usage
// Node.js: node --inspect, use Chrome DevTools

# Fix memory leaks
// Check for circular references
// Ensure connections are closed

# Optimize data structures
// Don't load all data into memory
// Use pagination

# Monitor memory usage
docker stats
```

---

## Getting Help

If you still can't solve the issue:

1. **Check logs**: `docker-compose logs <service>`
2. **Search documentation**: Check README.md, QUICKSTART.md, docs/
3. **GitHub Issues**: https://github.com/your-repo/issues
4. **Contact Support**: Create detailed bug report with:
   - Exact error message
   - Steps to reproduce
   - Environment (OS, Node version, Docker version, etc.)
   - Relevant logs
   - Expected vs actual behavior

---

**Last Updated**: December 2024  
**Maintainer**: CHETTAB Nazim


