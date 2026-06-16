# ARCHITECTURE_AND_SCALABILITY

# 1. MỤC TIÊU

Tài liệu mô tả kiến trúc triển khai hiện tại và lộ trình mở rộng hệ thống.

Mục tiêu:

* MVP đơn giản.
* Dễ triển khai.
* Dễ mở rộng.
* Không phải viết lại kiến trúc khi lượng người dùng tăng.

---

# 2. KIẾN TRÚC MVP V1

```text
Flutter
      ↓
NestJS
      ↓
PostgreSQL
      ↓
Socket.IO
```

MVP sử dụng:

* 1 Backend Instance
* 1 PostgreSQL Instance
* 1 Socket.IO Gateway

Không sử dụng:

* Redis
* Queue
* Kafka
* Kubernetes

trong giai đoạn đầu.

---

# 3. MỤC TIÊU TẢI

## Giai đoạn MVP

Dự kiến:

* 100 - 1.000 người dùng hoạt động

---

## Giai đoạn tăng trưởng

Dự kiến:

* 5.000 - 50.000 người dùng hoạt động

---

## Giai đoạn Scale

Dự kiến:

* 100.000+ người dùng hoạt động

---

# 4. CONTAINERIZATION

Toàn bộ hệ thống phải được thiết kế để hỗ trợ Docker.

Các service dự kiến:

```text
api
postgres
redis
```

Docker chưa bắt buộc trong MVP.

Docker Compose sẽ được triển khai ở giai đoạn tiếp theo.

---

# 5. REDIS

Redis chưa triển khai trong MVP.

Redis được thiết kế để bổ sung sau này cho:

## Cache

* Profile
* Match Suggestion
* Interest

## Online Status

Lưu trạng thái online.

Ví dụ:

```text
user:123 → online
```

## Socket Session

Ví dụ:

```text
user:123 → socket:abcxyz
```

---

# 6. QUEUE

Công nghệ:

```text
BullMQ
Redis
```

---

## Các tác vụ đưa vào Queue

### AI Processing

Ví dụ:

* Generate Bio
* Reply Suggestion
* Compatibility Analysis

---

### Notification

Ví dụ:

* Match mới
* Tin nhắn mới

---

### Email

Ví dụ:

* Verify Email
* Forgot Password

---

### Scheduled Job

Ví dụ:

* Daily Match Generation

---

# 7. THIẾT KẾ SERVICE ĐỂ HỖ TRỢ QUEUE

Không được gọi OpenAI trực tiếp từ Controller.

Sai:

```text
Controller
      ↓
OpenAI
```

Đúng:

```text
Controller
      ↓
AI Service
```

Sau này:

```text
Controller
      ↓
AI Service
      ↓
BullMQ
      ↓
Worker
      ↓
OpenAI
```

Không phải sửa API.

---

# 8. STORAGE

## MVP

Lưu trực tiếp PostgreSQL.

```text
BYTEA
```

Bao gồm:

* Image
* Voice

---

## Tương lai

```text
Cloudflare R2
```

hoặc

```text
AWS S3
```

Lưu trong database:

```text
media_url
```

---

# 9. WEBSOCKET SCALE

## MVP

```text
1 Socket.IO Gateway
```

---

## Scale

```text
Load Balancer
        │
 ┌──────┼──────┐
 │      │      │
 ▼      ▼      ▼

API1   API2   API3
```

Socket.IO sử dụng:

```text
Redis Adapter
```

để đồng bộ sự kiện.

---

# 10. DATABASE SCALE

## MVP

```text
PostgreSQL
```

---

## Scale

```text
Primary
    │
    ├── Replica 1
    └── Replica 2
```

Nguyên tắc:

Write → Primary

Read → Replica

---

# 11. MONITORING

Hệ thống phải hỗ trợ:

* Logging
* Error Tracking
* Metrics

Công nghệ dự kiến:

```text
Winston
Sentry
Prometheus
Grafana
```

---

# 12. SECURITY

Bắt buộc:

* JWT
* Refresh Token
* Rate Limiting
* Input Validation
* Helmet
* CORS

---

# 13. ROADMAP HẠ TẦNG

## MVP

* NestJS
* PostgreSQL
* Socket.IO

---

## V1.5

* Docker
* Redis
* BullMQ

---

## V2

* Multiple API Instances
* Redis Adapter
* Load Balancer

---

## V3

* S3 hoặc R2
* PostgreSQL Replica

---

## V4

* Kubernetes
* Auto Scaling
* Observability
