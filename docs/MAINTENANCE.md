# 🛠️ Maintenance & Operations Guide

Comprehensive guide for maintaining and operating the E-Commerce Platform in production.

## Table of Contents

- [Regular Maintenance](#regular-maintenance)
- [Monitoring](#monitoring)
- [Backups & Recovery](#backups--recovery)
- [Updates & Dependencies](#updates--dependencies)
- [Performance Optimization](#performance-optimization)
- [Security Updates](#security-updates)
- [Team Onboarding](#team-onboarding)
- [Incident Response](#incident-response)

---

## Regular Maintenance

### Daily Tasks

```bash
# Check system health
docker-compose ps

# Review error logs
docker-compose logs --since 1h backend
docker-compose logs --since 1h frontend

# Monitor disk usage
docker system df

# Verify database connectivity
docker-compose exec postgres psql -U postgres -c "SELECT NOW();"
```

### Weekly Tasks

```bash
# Check for dependency updates
npm outdated

# Review security advisories
npm audit

# Run test suite
npm test

# Vacuum database (optimize storage)
docker-compose exec postgres psql -U postgres -d ecommerce_db -c "VACUUM ANALYZE;"

# Clean up Docker resources
docker system prune --filter "until=168h"
```

### Monthly Tasks

```bash
# Update dependencies (carefully)
npm update
npm audit fix

# Review logs for patterns
# Check database size and growth
docker-compose exec postgres psql -U postgres -d ecommerce_db \
  -c "SELECT pg_size_pretty(pg_database_size('ecommerce_db'));"

# Performance review
# Security audit
# Backup verification
```

### Quarterly Tasks

```bash
# Major dependency updates
npm upgrade

# Full security scan
npm audit --audit-level=moderate

# Load testing
# Disaster recovery drill
# Architecture review
```

---

## Monitoring

### System Metrics

```bash
# Real-time resource usage
docker stats

# Container metrics
docker stats --no-stream

# Check specific service
docker stats backend
docker stats frontend
docker stats postgres
```

### Database Monitoring

```bash
# Active connections
docker-compose exec postgres psql -U postgres -d ecommerce_db -c \
  "SELECT datname, usename, state FROM pg_stat_activity;"

# Slow queries (if configured)
docker-compose exec postgres psql -U postgres -d ecommerce_db -c \
  "SELECT query, calls, total_time FROM pg_stat_statements ORDER BY total_time DESC LIMIT 10;"

# Table sizes
docker-compose exec postgres psql -U postgres -d ecommerce_db -c \
  "SELECT schemaname, tablename, pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) \
   FROM pg_tables ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC LIMIT 10;"

# Index usage
docker-compose exec postgres psql -U postgres -d ecommerce_db -c \
  "SELECT schemaname, tablename, indexname FROM pg_indexes ORDER BY tablename;"
```

### Application Monitoring

**Backend Health Check**:
```bash
curl http://localhost:5000/health

# Expected response
{
  "status": "healthy",
  "timestamp": "2024-01-01T00:00:00Z",
  "uptime": 3600
}
```

**Frontend Health Check**:
```bash
curl http://localhost:3000/

# Expected: HTML response with status 200
```

### Key Metrics to Monitor

| Metric | Threshold | Action |
|--------|-----------|--------|
| CPU Usage | > 80% | Scale up or optimize code |
| Memory Usage | > 85% | Investigate memory leaks |
| Disk Usage | > 90% | Clean up or expand storage |
| Response Time | > 2s | Optimize queries/caching |
| Error Rate | > 1% | Review error logs |
| Database Connections | > 90% | Increase pool size |

---

## Backups & Recovery

### Database Backups

#### Automatic Backup (Recommended)

Configure your hosting provider:

**AWS RDS**:
- Automatic backups enabled
- Retention: 30 days
- Backup window: 02:00-03:00 UTC

**Render/Supabase**:
- Automatic daily backups
- 30-day retention

#### Manual Backup

```bash
# Create backup
docker-compose exec postgres pg_dump -U postgres ecommerce_db > backup_$(date +%Y%m%d_%H%M%S).sql

# Compress backup
gzip backup_YYYYMMDD_HHMMSS.sql

# List backups
ls -lah backup_*.sql.gz
```

### Restore from Backup

```bash
# Stop services
docker-compose down

# Create new database
docker-compose up -d postgres
docker-compose exec postgres psql -U postgres -c "CREATE DATABASE ecommerce_db_restore;"

# Restore backup
docker-compose exec postgres psql -U postgres ecommerce_db_restore < backup.sql

# Verify restoration
docker-compose exec postgres psql -U postgres -d ecommerce_db_restore -c "SELECT COUNT(*) FROM \"User\";"

# Swap databases (after verification)
docker-compose exec postgres psql -U postgres \
  -c "DROP DATABASE ecommerce_db;" \
  -c "ALTER DATABASE ecommerce_db_restore RENAME TO ecommerce_db;"
```

### Application Backups

```bash
# Backup configuration files
tar -czf config_backup_$(date +%Y%m%d).tar.gz \
  .env \
  apps/backend/.env \
  apps/frontend/.env \
  docker-compose.yml

# Backup source code
git bundle create source_backup_$(date +%Y%m%d).bundle --all

# Store backups securely
# S3, GCS, Azure Blob Storage, etc.
```

### Backup Verification

```bash
# Weekly restore test (use separate database)
docker-compose exec postgres psql -U postgres -c "CREATE DATABASE test_restore FROM ecommerce_db TEMPLATE;"

# Run queries to verify
docker-compose exec postgres psql -U postgres -d test_restore -c "SELECT COUNT(*) FROM \"Product\";"

# Clean up
docker-compose exec postgres psql -U postgres -c "DROP DATABASE test_restore;"
```

---

## Updates & Dependencies

### Security Update Procedure

```bash
# 1. Check available updates
npm audit
npm outdated

# 2. Create backup
docker-compose exec postgres pg_dump -U postgres ecommerce_db > pre_update_backup.sql

# 3. Update dependencies (in order of priority)
npm install

# 4. Run tests
npm test

# 5. Rebuild images
docker-compose build --no-cache

# 6. Test in staging environment first
docker-compose -f docker-compose.yml up -d

# 7. Run smoke tests
curl http://localhost:5000/health
curl http://localhost:3000/

# 8. Monitor for errors (1-2 hours)
docker-compose logs -f backend
docker-compose logs -f frontend

# 9. If issues, rollback
# Restore from backup and previous container versions
```

### Node.js Update

```bash
# Check current version
node --version

# Update Node.js locally
nvm install 20.11  # Latest stable
nvm use 20.11

# Update in Docker
# Update FROM node:20-alpine in both Dockerfiles
# Rebuild images
docker-compose build --no-cache

# Test thoroughly
```

### Package Updates

```bash
# Minor updates (safe)
npm update

# Major updates (test thoroughly)
npm upgrade package-name

# Specific version
npm install package-name@version

# After updates, rebuild and test
npm run build
npm test
docker-compose build --no-cache
```

---

## Performance Optimization

### Database Query Optimization

```bash
# Enable slow query log
docker-compose exec postgres psql -U postgres -d ecommerce_db \
  -c "ALTER SYSTEM SET log_min_duration_statement = 1000;"
docker-compose exec postgres psql -U postgres -c "SELECT pg_reload_conf();"

# Analyze slow queries
docker-compose exec postgres psql -U postgres -d ecommerce_db \
  -c "EXPLAIN ANALYZE SELECT * FROM \"Product\" WHERE price > 100;"

# Add indexes for frequently filtered columns
docker-compose exec postgres psql -U postgres -d ecommerce_db -c \
  "CREATE INDEX IF NOT EXISTS idx_product_price ON \"Product\"(price);
   CREATE INDEX IF NOT EXISTS idx_order_status ON \"Order\"(status);
   CREATE INDEX IF NOT EXISTS idx_review_rating ON \"Review\"(rating);"
```

### Connection Pooling

```bash
# Verify current pool settings
# File: apps/backend/src/index.ts
// Prisma connection pooling:
// datasource db {
//   provider = "postgresql"
//   url      = env("DATABASE_URL")
// }

# Tune for production (20-40 connections)
# DATABASE_URL="postgresql://...?connection_limit=30"
```

### Caching Strategy

```bash
# Implement Redis caching (optional enhancement)
# For frequently accessed data:
// - Product listings
// - Category lists
// - User profiles
// - Order summaries

# Cache invalidation on updates
// Clear cache when product updated
// Clear cache when order created
```

### API Response Optimization

```bash
# Enable pagination
// GET /api/products?page=1&limit=20

# Select only needed fields
// GET /api/products?fields=id,name,price

# Use proper HTTP caching
// Add Cache-Control headers
// Set ETag for resources

# Compress responses
// Enable gzip in Express
app.use(compression());
```

---

## Security Updates

### Security Audit Checklist

```bash
# Weekly
npm audit
npm audit fix --audit-level=moderate

# Monthly
# Review access logs for suspicious activity
# Check for failed login attempts
docker-compose logs backend | grep "UNAUTHORIZED"

# Quarterly
# Security penetration testing
# Dependency security review
# Access control audit
```

### Secret Management

```bash
# Never commit secrets to git
git log --oneline -S "SECRET_KEY" -- apps/

# Rotate secrets regularly
# Update JWT_SECRET every 90 days
# Update database credentials every 180 days
# Update API keys when providers recommend

# Use environment variables
echo "NEVER hardcode secrets"

# Secrets in production
# Use managed services:
// - AWS Secrets Manager
// - Azure Key Vault
// - HashiCorp Vault
// - Render Secrets
```

### SSL/TLS Certificates

```bash
# For self-managed deployments
# Use Let's Encrypt (free)

# Nginx/Apache
# Configure SSL with Certbot
certbot certonly --standalone -d your-domain.com

# Docker
# Mount certificates in docker-compose
volumes:
  - ./certs:/etc/letsencrypt

# Auto-renewal
# Set up cron job
0 3 * * * certbot renew --quiet
```

---

## Team Onboarding

### New Developer Setup

```bash
# 1. Clone repository
git clone <your-repo>
cd e-commerce

# 2. Run setup script
bash setup.sh  # Linux/Mac
setup.bat      # Windows

# 3. Start services
docker-compose up -d

# 4. Initialize database
docker-compose exec backend npx prisma migrate dev
docker-compose exec backend npx prisma db seed

# 5. Verify setup
bash check-project.sh  # Linux/Mac
check-project.bat      # Windows

# 6. Run test suite
npm test
```

### Documentation for New Team Members

1. **Start Here**: `README.md` - Project overview
2. **Setup**: `QUICKSTART.md` - 5-minute start
3. **Learn**: `docs/ARCHITECTURE.md` - System design
4. **Reference**: `docs/API.md` - API endpoints
5. **Contribute**: `CONTRIBUTING.md` - Guidelines

### Development Standards

```bash
# Code style
npm run lint              # Check code style
npm run format            # Auto-format code

# Type checking
npm run type-check        # Check TypeScript

# Testing
npm test                  # Run tests
npm run test:coverage     # Coverage report

# Building
npm run build             # Build for production
npm run dev               # Development mode
```

### Git Workflow

```bash
# Branch naming
feature/feature-name      # New features
bugfix/bug-name          # Bug fixes
chore/maintenance-work   # Maintenance
docs/documentation-update # Documentation

# Commit messages
git commit -m "feat: add product search"
git commit -m "fix: resolve cart bug"
git commit -m "docs: update API docs"

# Code review
# Require 1 approval before merge
# Run tests before merging
# Check test coverage
```

---

## Incident Response

### Incident Response Plan

```
1. DETECT
   ├─ Monitoring alerts
   ├─ User reports
   └─ Error tracking

2. ASSESS
   ├─ Severity level
   ├─ Impact scope
   └─ Root cause

3. RESPOND
   ├─ Activate incident commander
   ├─ Communicate status
   └─ Start remediation

4. RECOVER
   ├─ Fix issue
   ├─ Verify solution
   └─ Restore service

5. RESOLVE
   ├─ Post-incident review
   ├─ Document lessons
   └─ Implement prevention
```

### Severity Levels

| Level | Description | Response Time | Example |
|-------|-------------|----------------|---------|
| **Critical** | Complete service outage | 15 min | Database down |
| **High** | Major feature broken | 30 min | Login fails for all users |
| **Medium** | Feature partially broken | 2 hours | Search not working |
| **Low** | Minor issue | 8 hours | Typo in UI |

### Common Incidents

#### Database Connection Failed

```bash
# 1. Check database status
docker-compose ps postgres

# 2. Check connection string
env | grep DATABASE_URL

# 3. Restart database
docker-compose restart postgres

# 4. Verify connectivity
docker-compose exec postgres psql -U postgres -c "SELECT 1;"

# 5. If still failing, restore from backup
# See Backups & Recovery section
```

#### High Memory Usage

```bash
# 1. Check resource usage
docker stats backend

# 2. Identify process consuming memory
docker top backend

# 3. Check for memory leaks
docker-compose logs backend | grep "heap"

# 4. Restart if necessary
docker-compose restart backend

# 5. Investigate root cause
# - Check for infinite loops
# - Look for circular references
# - Review recent changes
```

#### Slow API Responses

```bash
# 1. Check backend status
curl -w "@curl-format.txt" http://localhost:5000/api/products

# 2. Check database query time
docker-compose logs backend | grep "query"

# 3. Check system resources
docker stats backend

# 4. Analyze slow queries
# See Performance Optimization section

# 5. Implement caching if needed
```

#### High Error Rate

```bash
# 1. Check error logs
docker-compose logs backend | grep ERROR
docker-compose logs frontend | grep error

# 2. Check recent deployments
git log --oneline -5

# 3. Review error traces
# Use error tracking service (Sentry)

# 4. Rollback if necessary
git revert <commit-hash>
docker-compose build --no-cache
docker-compose restart backend

# 5. Deploy fix once resolved
```

### Communication During Incidents

**Notification Channels**:
- Slack #incidents channel
- Email alerts to team
- Status page updates
- Customer notifications (if applicable)

**Communication Template**:
```
🚨 INCIDENT: [Name] - [Severity]

Status: INVESTIGATING
Impact: [What's affected]
ETA: [Estimated time to fix]

Updates:
- [Time]: Detected issue
- [Time]: Identified root cause
- [Time]: Implementing fix
```

---

## Service Level Agreements (SLAs)

### Target Metrics

| Metric | Target | Monitoring |
|--------|--------|------------|
| Availability | 99.9% | Uptime robot |
| Response Time | < 500ms | APM tool |
| Error Rate | < 0.5% | Error tracking |
| Page Load Time | < 3s | Web analytics |
| Database Response | < 100ms | Query logs |

### Measuring Uptime

```bash
# Calculate monthly uptime
# Total minutes in month: 43200
# Downtime: 20 minutes
# Uptime: (43200 - 20) / 43200 * 100 = 99.95%

# Tools:
// - UptimeRobot
// - StatusCake
// - Pingdom
// - Custom monitoring
```

---

## Documentation Maintenance

### Keep Documentation Updated

```bash
# When deploying changes
# 1. Update README.md if needed
# 2. Update API.md if endpoints changed
# 3. Update ARCHITECTURE.md if design changed
# 4. Update TROUBLESHOOTING.md with new issues

# Version documentation
# docs/v1.0/
# docs/v2.0/

# Changelog
CHANGELOG.md
- [1.2.0] - 2024-01-15
  - Added: Feature X
  - Fixed: Bug Y
  - Changed: Deprecated Z
```

---

## Disaster Recovery Plan

### Recovery Time Objectives (RTO)

| Component | RTO | Recovery Method |
|-----------|-----|-----------------|
| Frontend | 5 min | Redeploy from Vercel |
| Backend | 15 min | Redeploy from repo |
| Database | 30 min | Restore from backup |
| Complete System | 1 hour | Full recovery procedure |

### Full Recovery Procedure

```bash
# 1. Stop all services
docker-compose down

# 2. Restore database from backup
# See Backups & Recovery section

# 3. Rebuild and restart services
docker-compose up -d --build

# 4. Run migrations
docker-compose exec backend npx prisma migrate deploy

# 5. Verify services
curl http://localhost:5000/health
curl http://localhost:3000/

# 6. Monitor logs
docker-compose logs -f

# 7. Notify users
# Post status update
```

---

## Tools & Resources

### Monitoring Tools
- UptimeRobot (uptime monitoring)
- DataDog (APM & monitoring)
- New Relic (application monitoring)
- Prometheus (metrics)
- Grafana (visualization)

### Error Tracking
- Sentry (error tracking)
- Rollbar (error monitoring)
- LogRocket (session replay)

### Security
- npm audit (dependency scanning)
- Snyk (vulnerability scanning)
- OWASP ZAP (security testing)

### Database
- pgAdmin (PostgreSQL management)
- DBeaver (database client)
- pgBadger (log analyzer)

---

## Contact & Escalation

### On-Call Schedule
```
Monday-Friday: 9:00-18:00 (Team A)
Weekends: Rotation (Team B)
Critical: Always on call
```

### Escalation Path
```
1. First responder (on-call engineer)
2. Team lead
3. Engineering manager
4. CTO (if needed)
```

### Emergency Contacts
```
Slack: #incidents channel
Email: oncall@company.com
Phone: +1-XXX-XXX-XXXX (emergency only)
```

---

**Last Updated**: December 2024  
**Maintained by**: DevOps Team  
**Review Frequency**: Quarterly


