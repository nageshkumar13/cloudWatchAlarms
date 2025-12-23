# 📊 Chimera CloudWatch Dashboard

A **production-grade, full-stack CloudWatch observability dashboard** built using a *Chimera design philosophy* — where **each widget answers an operational question**, not just displays raw metrics.

This dashboard is designed for **real production systems**, not demos.

---

## 🧠 What “Chimera” Means Here

A **Chimera widget** combines:
- Multiple metrics
- Metric math / normalization
- Percentiles over averages
- Context from multiple AWS services

➡️ Result: **Actionable signals instead of noisy charts**

---

## 🧮 Dashboard Summary (Verified)

- **Total Widgets:** **33**
- **Regions:** `us-east-1`
- **Visualization Types:**
  - Time series
  - Single-value KPIs
  - Log Insights
  - Text / navigation widgets

> ✅ Widget count has been **manually re-verified** against the final JSON.  
> No hidden, duplicated, or implicit widgets are included.

---

## 🧭 Architecture Coverage

This dashboard provides **end-to-end observability** across:

- **Traffic & Availability** → Application Load Balancer
- **Compute (Containers)** → ECS + Container Insights
- **Messaging** → Amazon SQS
- **Compute (Serverless)** → AWS Lambda
- **Caching** → Amazon ElastiCache (Redis)
- **Database** → Amazon RDS
- **Logs & RCA** → CloudWatch Logs Insights

---

## 📐 Widget Breakdown (By Layer)

---

### 1️⃣ Traffic & Availability — ALB

| # | Widget |
|--:|-------|
| 1 | Request Count |
| 2 | Availability % (derived) |
| 3 | Target Response Time (p99) |
| 4 | ALB Request Count & Errors |

**Why this layer exists**
- User-facing health
- SLA / SLO monitoring
- Traffic vs error correlation
- Tail latency visibility (p99)

---

### 2️⃣ Compute — ECS (Containers)

| # | Widget |
|--:|-------|
| 5 | Task Count (Time Series) |
| 6 | Backend CPU Utilization |
| 7 | Frontend CPU Utilization |
| 8 | Task Count — Single Value (normalized) |
| 9 | Running Job Tasks — Single Value |

**Why this layer exists**
- Validate autoscaling behavior
- Detect deployment failures
- Identify CPU-bound services
- Ensure desired vs running tasks match

---

### 3️⃣ Messaging — SQS

| # | Widget |
|--:|-------|
|10 | Messages Visible (Single Value) |
|11 | Oldest Message Age |
|12 | SQS Message Flow |
|13 | SQS Queue Depth & Age |

**Why this layer exists**
- Detect backlog growth
- Identify stuck or slow consumers
- Monitor SLA breaches
- Validate throughput consistency

---

### 4️⃣ Compute — Lambda

| # | Widget |
|--:|-------|
|14 | Lambda Poller Invocations |
|15 | Lambda Concurrent Executions |
|16 | Lambda Errors |
|17 | Lambda Duration (p90 / p95 / p99) |

**Why this layer exists**
- Concurrency pressure detection
- Cold-start & tail latency analysis
- Failure correlation with traffic
- Capacity and memory tuning

---

### 5️⃣ Observability & Navigation

| # | Widget |
|--:|-------|
|18 | Quick Links (Text Widget) |
|19 | Recent Application Errors (Logs Insights) |

**Why this layer exists**
- Zero-click drill-downs
- Faster incident response
- Centralized error visibility
- Reduced MTTR during outages

---

### 6️⃣ Cache — Redis (ElastiCache)

| # | Widget |
|--:|-------|
|20 | Redis Evictions |
|21 | Redis Database Memory Usage % |
|22 | Redis Swap Usage |
|23 | Redis CPU Utilization |
|24 | Redis Engine CPU Utilization |
|25 | Current Connections |

**Why this layer exists**
- Memory pressure detection
- Prevent cache churn & data loss
- Identify connection leaks
- Redis performance tuning

---

### 7️⃣ Database — RDS

| # | Widget |
|--:|-------|
|26 | RDS CPU Utilization |
|27 | RDS Free Storage Space |
|28 | RDS Freeable Memory |
|29 | RDS Disk Queue Depth |
|30 | RDS Read & Write IOPS |
|31 | RDS Read & Write Latency |
|32 | RDS Network Throughput |
|33 | RDS Database Connections |

**Why this layer exists**
- DB capacity planning
- IO contention detection
- Connection pool safety
- End-to-end performance correlation

---

## 🧠 Design Principles Used

- **Derived metrics over raw metrics**
  - Availability %, normalized task counts
- **Percentiles over averages**
  - p90 / p95 / p99 used consistently
- **Single-value KPIs for fast decisions**
- **Correlation-first layout**
  - Traffic → Compute → Queue → Cache → DB
- **Incident-ready by default**
  - Logs + console links embedded

---

## 🎯 Intended Audience

- DevOps Engineers
- SREs
- Platform Engineers
- Backend Engineers operating production systems
- Senior-level interviews & portfolio reviews

---

## 🚀 Usage

- Import the JSON into **CloudWatch Dashboards**
- Parameterize using:
  - `ecs_cluster`
  - `ecs_lb`
  - `queue_name`
  - `func_name`
  - `redis_cluster_id`
  - `db_id`
- Best deployed via **Terraform (Dashboard-as-Code)**

---

## 🏁 Final Notes

- This dashboard is **intentionally dense but deliberate**
- Every widget has a **clear operational reason**
- No decorative or redundant metrics exist
- Suitable for:
  - Production environments
  - SRE operations
  - Architecture reviews
  - Senior DevOps interviews

---

**Author:**  
Designed with a *Chimera observability mindset* — actionable, correlated, and production-first.
