# 09_BACKEND_FOLDER_STRUCTURE.md

# MỤC TIÊU

Backend phải tuân theo:

* Clean Architecture
* Modular Architecture
* Domain Driven Design (DDD Lite)
* Scalable Architecture

Không được viết theo kiểu:

```text
controllers/
services/
entities/
```

toàn cục.

Mỗi module phải tự quản lý domain của nó.

---

# ROOT STRUCTURE

```text
src/

├── main.ts

├── app.module.ts

├── common/

├── config/

├── database/

├── modules/

├── sockets/

├── jobs/

├── integrations/
```

---

# COMMON

Chứa code dùng chung.

```text
common/

├── constants/

├── decorators/

├── dto/

├── enums/

├── exceptions/

├── filters/

├── guards/

├── interceptors/

├── pipes/

├── utils/
```

---

# CONFIG

```text
config/

├── app.config.ts

├── auth.config.ts

├── database.config.ts

├── storage.config.ts

├── ai.config.ts
```

---

# DATABASE

```text
database/

├── migrations/

├── seeds/

├── data-source.ts
```

---

# MODULES

```text
modules/

├── auth/

├── users/

├── profiles/

├── preferences/

├── photos/

├── interests/

├── personality/

├── matching/

├── conversations/

├── messages/

├── notifications/

├── devices/

├── ai/

├── admin/
```

---

# CẤU TRÚC MODULE CHUẨN

Ví dụ:

```text
profiles/
```

---

```text
profiles/

├── controllers/

├── dto/

├── entities/

├── repositories/

├── services/

├── mappers/

├── profiles.module.ts
```

---

# CONTROLLERS

Chỉ nhận request.

Ví dụ:

```ts
@Get('me')
getProfile()
```

Không chứa business logic.

---

# SERVICES

Chứa business logic.

Ví dụ:

```text
Create Profile

Update Profile

Get Profile
```

---

# REPOSITORIES

Truy cập database.

Ví dụ:

```text
ProfileRepository
```

Không query database trong service.

---

# ENTITIES

TypeORM Entity.

Ví dụ:

```text
ProfileEntity
```

---

# DTO

Request DTO

Response DTO

Ví dụ:

```text
CreateProfileDto

UpdateProfileDto

ProfileResponseDto
```

---

# MAPPERS

Chuyển đổi:

```text
Entity
↓
Response DTO
```

Ví dụ:

```text
ProfileMapper
```

---

# AUTH MODULE

```text
auth/

├── controllers/

├── dto/

├── services/

├── strategies/

├── guards/

├── entities/

├── repositories/

├── auth.module.ts
```

---

# STRATEGIES

```text
jwt.strategy.ts

refresh.strategy.ts
```

---

# GUARDS

```text
jwt-auth.guard.ts

roles.guard.ts
```

---

# PROFILE MODULE

```text
profiles/

├── controllers/

├── dto/

├── entities/

├── repositories/

├── services/

├── mappers/

├── profiles.module.ts
```

---

# MATCHING MODULE

```text
matching/

├── controllers/

├── dto/

├── entities/

├── repositories/

├── services/

├── mappers/

├── matching.module.ts
```

Service:

```text
Like User

Match User

Suggestion User
```

---

# CONVERSATIONS MODULE

```text
conversations/

├── controllers/

├── dto/

├── entities/

├── repositories/

├── services/
```

---

# MESSAGES MODULE

```text
messages/

├── controllers/

├── dto/

├── entities/

├── repositories/

├── services/
```

---

# SOCKETS

Tách riêng WebSocket.

```text
sockets/

├── gateways/

├── dto/

├── adapters/
```

---

# GATEWAYS

```text
chat.gateway.ts
```

Chịu trách nhiệm:

```text
join room

leave room

send message

typing
```

---

# REDIS ADAPTER

(V2)

```text
redis.adapter.ts
```

---

# JOBS

BullMQ Ready.

```text
jobs/

├── processors/

├── queues/

├── workers/
```

---

# AI PROCESSOR

```text
ai.processor.ts
```

---

# NOTIFICATION PROCESSOR

```text
notification.processor.ts
```

---

# INTEGRATIONS

Dịch vụ bên ngoài.

```text
integrations/

├── openai/

├── storage/

├── notification/
```

---

# OPENAI

```text
integrations/openai/

├── openai.service.ts
```

---

# STORAGE

```text
integrations/storage/

├── storage.service.ts
```

MVP:

```text
MinIO
```

Production:

```text
Cloudflare R2
```

---

# NOTIFICATION

```text
integrations/notification/

├── fcm.service.ts
```

---

# RESPONSE FORMAT

Mọi API trả về:

```json
{
  "success": true,
  "data": {},
  "message": ""
}
```

---

# ENVIRONMENT

```text
.env

.env.local

.env.development

.env.production
```

---

# ENV VARIABLES

```env
APP_PORT=

DB_HOST=
DB_PORT=
DB_NAME=
DB_USER=
DB_PASSWORD=

JWT_SECRET=
JWT_EXPIRES_IN=

REFRESH_SECRET=
REFRESH_EXPIRES_IN=

OPENAI_API_KEY=

REDIS_HOST=
REDIS_PORT=

MINIO_ENDPOINT=
MINIO_ACCESS_KEY=
MINIO_SECRET_KEY=
```

---

# RULES

Controller

```text
Không query DB
Không gọi OpenAI
Không xử lý business
```

---

Service

```text
Không viết SQL
```

---

Repository

```text
Chỉ làm việc với DB
```

---

External Service

```text
OpenAI
FCM
Storage
```

bắt buộc nằm trong:

```text
integrations/
```

---

# SCALE READY

Thiết kế hỗ trợ:

```text
Docker

Redis

BullMQ

Socket.IO Redis Adapter

Cloudflare R2

PostgreSQL Replica

Kubernetes
```

mà không phải thay đổi cấu trúc source code.
