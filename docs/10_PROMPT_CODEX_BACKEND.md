# PROMPT GENERATE BACKEND

Bạn là Senior Solution Architect, Senior NestJS Developer và Database Architect.

Hãy tạo toàn bộ Backend cho dự án Dating App AI Matching dựa trên các tài liệu sau:

```text
01_PROJECT_REQUIREMENTS.md

02_ERD.md

03_API_SPEC_V1.md

04_CODING_RULES.md

05_ARCHITECTURE_AND_SCALABILITY.md

06_DATABASE_SCHEMA_V2.1.sql

07_USE_CASE.md

08_SWAGGER_STRUCTURE.md

09_BACKEND_FOLDER_STRUCTURE.md
```

---

# MỤC TIÊU

Xây dựng backend production-ready.

Công nghệ:

```text
NestJS 11

TypeScript

TypeORM

PostgreSQL

JWT Authentication

Refresh Token

Swagger

Socket.IO

Redis Ready

BullMQ Ready

Docker Ready

OpenAI Ready

MinIO Ready

Cloudflare R2 Ready
```

---

# QUY TẮC BẮT BUỘC

## 1. Clean Architecture

Controller:

```text
Không chứa business logic
```

Service:

```text
Không query database trực tiếp
```

Repository:

```text
Chỉ xử lý database
```

---

## 2. Modular Architecture

Mỗi module phải có:

```text
controllers/
dto/
entities/
repositories/
services/
mappers/
```

---

## 3. Validation

Bắt buộc sử dụng:

```text
class-validator
class-transformer
```

Ví dụ:

```ts
@IsEmail()
email: string;

@MinLength(6)
password: string;
```

---

## 4. Swagger

Mọi endpoint phải có:

```text
@ApiTags()

@ApiOperation()

@ApiResponse()

@ApiBearerAuth()
```

---

## 5. Response Format

Tất cả API phải trả về:

```json
{
  "success": true,
  "data": {},
  "message": ""
}
```

Tạo:

```text
ApiResponseDto<T>
```

dùng chung toàn hệ thống.

---

# MODULES PHẢI TẠO

## Auth Module

Bao gồm:

```text
Register

Login

Refresh Token

Logout
```

Entity:

```text
User

RefreshToken
```

---

## Profile Module

Bao gồm:

```text
Get Profile

Update Profile

Get User Profile
```

---

## Preference Module

Bao gồm:

```text
Get Preference

Update Preference
```

---

## Photo Module

Bao gồm:

```text
Upload Photo

Delete Photo

Set Avatar

List Photos
```

Upload qua:

```text
StorageService
```

Không upload trực tiếp trong controller.

---

## Interest Module

Bao gồm:

```text
List Interests

Update User Interests
```

---

## Personality Module

Bao gồm:

```text
Get Questions

Save Answers

Get Answers
```

---

## Matching Module

Bao gồm:

```text
Suggestions

Like User

Pass User

List Matches

Match Detail
```

Tách riêng:

```text
MatchingService

MatchingRepository
```

---

## Conversation Module

Bao gồm:

```text
List Conversations

Conversation Detail
```

---

## Message Module

Bao gồm:

```text
Send Text

Send Image

Send Voice

Delete Message

Read Message
```

---

## Notification Module

Bao gồm:

```text
List Notifications

Read Notification

Read All Notifications
```

---

## Device Module

Bao gồm:

```text
Register Device

Delete Device
```

---

## AI Module

Bao gồm:

```text
Suggest Question

Suggest Reply

Improve Bio
```

Tạo:

```text
OpenAIService
```

trong:

```text
integrations/openai
```

---

# WEBSOCKET

Tạo:

```text
ChatGateway
```

Namespace:

```text
/chat
```

Events:

```text
join_conversation

leave_conversation

send_message

receive_message

typing

stop_typing

message_seen
```

Authentication:

```text
JWT
```

---

# DATABASE

Sử dụng:

```text
TypeORM
```

Tạo Entity cho tất cả bảng:

```text
users

refresh_tokens

profiles

user_preferences

photos

interests

user_interests

personality_questions

personality_answers

likes

matches

match_details

conversations

messages

notifications

user_devices

ai_requests

ai_responses
```

Quan hệ phải đúng với ERD.

---

# STORAGE

Tạo abstraction:

```ts
interface StorageProvider
```

Implement:

```text
MinioStorageProvider
```

để sau này thay bằng:

```text
CloudflareR2StorageProvider
```

không cần sửa business logic.

---

# AUTH

Sử dụng:

```text
Access Token

Refresh Token
```

Tạo:

```text
JwtStrategy

RefreshStrategy
```

Tạo Guard:

```text
JwtAuthGuard
```

---

# SECURITY

Bắt buộc:

```text
Helmet

CORS

Rate Limit

ValidationPipe

Global Exception Filter
```

---

# CONFIG

Tạo module:

```text
ConfigModule
```

Environment:

```text
local

development

production
```

---

# DOCKER

Tạo:

```text
Dockerfile

docker-compose.yml
```

Services:

```text
api

postgres

redis

minio
```

---

# TESTING

Tạo cấu trúc:

```text
unit tests

integration tests
```

cho:

```text
AuthService

ProfileService

MatchingService
```

---

# KẾT QUẢ MONG MUỐN

Sinh toàn bộ source code backend hoàn chỉnh.

Ưu tiên:

1. Cấu trúc thư mục
2. Entity
3. DTO
4. Repository
5. Service
6. Controller
7. Swagger
8. WebSocket
9. Docker
10. Test

Nếu source code quá dài:

Hãy sinh theo từng phase:

```text
Phase 1:
Project Setup

Phase 2:
Database + Entities

Phase 3:
Auth Module

Phase 4:
Profile Module

Phase 5:
Matching Module

Phase 6:
Chat Module

Phase 7:
AI Module

Phase 8:
Docker + Final Setup
```

Mỗi phase phải build được và chạy được trước khi sang phase tiếp theo.
