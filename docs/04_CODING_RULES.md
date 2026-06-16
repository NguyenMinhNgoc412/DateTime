# CODING_RULES.md

# 1. MỤC TIÊU

Tài liệu này định nghĩa các quy tắc bắt buộc khi phát triển dự án AI Matchmaking Dating App.

Mọi code được sinh ra bởi AI hoặc lập trình viên đều phải tuân thủ tài liệu này.

---

# 2. KIẾN TRÚC HỆ THỐNG

## Backend

Framework:

* NestJS

Ngôn ngữ:

* TypeScript

Kiến trúc:

* Modular Monolith

Không sử dụng Microservice trong MVP.

---

## Mobile

Framework:

* Flutter

State Management:

* Riverpod

Networking:

* Dio

Realtime:

* socket_io_client

---

## Database

* PostgreSQL

ORM:

* TypeORM

Database Access:
- Repository Pattern

Thiết kế Repository phải hỗ trợ Read/Write Separation trong tương lai.

---

## Realtime

* Socket.IO

---

## Queue Ready

Mọi tác vụ xử lý dài hơn 500ms phải được đóng gói thành Service riêng.

Không được gọi trực tiếp:

- OpenAI
- Email Provider
- Push Notification

từ Controller.

Controller → Service → External Provider

---

## Docker Ready

Không sử dụng đường dẫn tuyệt đối.

Không hardcode host.

Mọi cấu hình phải lấy từ ENV.

---
# 3. CẤU TRÚC THƯ MỤC BACKEND

```text
src/

auth/

users/

profiles/

photos/

interests/

personality/

matching/

chat/

ai/

admin/

common/

config/

database/
```

---

# 4. QUY TẮC MODULE

Mỗi module bắt buộc phải có:

```text
module-name/

controller/
service/
entity/
dto/
```

Ví dụ:

```text
users/

user.controller.ts

user.service.ts

entities/
 └── user.entity.ts

dto/
 ├── create-user.dto.ts
 └── update-user.dto.ts
```

---

# 5. QUY TẮC ENTITY

## Primary Key

Tất cả bảng sử dụng:

```ts
@PrimaryGeneratedColumn("uuid")
```

Ví dụ:

```ts
id: string;
```

---

## Timestamp

Tất cả entity phải có:

```ts
created_at
updated_at
```

Ví dụ:

```ts
@CreateDateColumn()
createdAt: Date;

@UpdateDateColumn()
updatedAt: Date;
```

---

## Soft Delete

Tạm thời KHÔNG sử dụng Soft Delete trong MVP.

Sử dụng hard delete.

---

# 6. QUY TẮC DTO

Mọi request body phải sử dụng DTO.

Không được nhận dữ liệu trực tiếp bằng any.

Ví dụ:

```ts
@Post()
create(
  @Body() dto: CreateUserDto,
) {}
```

---

## Validation

Bắt buộc sử dụng:

```text
class-validator
class-transformer
```

Ví dụ:

```ts
@IsEmail()
email: string;

@MinLength(8)
password: string;
```

---

# 7. QUY TẮC SERVICE

Service chứa business logic.

Controller không được xử lý nghiệp vụ.

Ví dụ:

Sai:

```ts
@Post()
async create() {
  // business logic
}
```

Đúng:

```ts
@Post()
async create(
  @Body() dto: CreateUserDto,
) {
  return this.userService.create(dto);
}
```

---

# 8. QUY TẮC REPOSITORY

Service không được viết SQL trực tiếp.

Sử dụng Repository Pattern.

Ví dụ:

```ts
constructor(
  @InjectRepository(User)
  private readonly userRepository: Repository<User>,
) {}
```

---

# 9. QUY TẮC API

Chuẩn RESTful.

Ví dụ:

```http
GET /users

GET /users/:id

POST /users

PATCH /users/:id

DELETE /users/:id
```

---

# 10. RESPONSE FORMAT

Tất cả API phải trả về format thống nhất.

## Success

```json
{
  "success": true,
  "message": "Success",
  "data": {}
}
```

---

## Error

```json
{
  "success": false,
  "message": "Error message",
  "data": null
}
```

---

# 11. AUTHENTICATION

Sử dụng:

```text
JWT Access Token
JWT Refresh Token
```

---

## Password

Bắt buộc hash bằng:

```text
bcrypt
```

---

## Authorization Header

```http
Authorization: Bearer TOKEN
```

---

# 12. ROLE

Chỉ sử dụng:

```text
USER
ADMIN
```

Ví dụ:

```ts
export enum UserRole {
  USER = "USER",
  ADMIN = "ADMIN",
}
```

---

# 13. QUY TẮC CHAT

Realtime sử dụng:

```text
Socket.IO
```

---

## Namespace

```text
/chat
```

---

## Room

```text
conversation:{conversationId}
```

Ví dụ:

```text
conversation:123
```

---

## Event

Client:

```text
send_message
seen_message
typing_start
typing_stop
```

Server:

```text
new_message
message_seen
user_online
user_offline
typing
```

---

# 14. QUY TẮC MESSAGE

Các loại message:

```ts
TEXT
IMAGE
VOICE
```

Ví dụ:

```ts
export enum MessageType {
  TEXT = "TEXT",
  IMAGE = "IMAGE",
  VOICE = "VOICE",
}
```

---

# 15. QUY TẮC MEDIA

MVP:

Lưu trực tiếp PostgreSQL.

```text
BYTEA
```

Bao gồm:

* Ảnh
* Voice

---

Tương lai:

```text
AWS S3
Cloudflare R2
```

Chỉ thay:

```text
file_data

↓

media_url
```

Không thay đổi business logic.

---

# 16. QUY TẮC AI

AI không được:

* Tự động gửi tin nhắn
* Tự động trả lời
* Tự động chỉnh sửa tin nhắn

---

AI chỉ hoạt động khi người dùng yêu cầu.

---

API AI:

```http
POST /ai/generate-bio

POST /ai/ice-breaker

POST /ai/reply-suggestion

POST /ai/compatibility
```

---

# 17. QUY TẮC ERROR HANDLING

Sử dụng:

```ts
HttpException
NotFoundException
BadRequestException
UnauthorizedException
```

Không trả lỗi dạng string thuần.

---

# 18. QUY TẮC LOGGING

Sử dụng:

```ts
Logger
```

Ví dụ:

```ts
private readonly logger =
  new Logger(ChatService.name);
```

---

# 19. QUY TẮC ENVIRONMENT

Biến môi trường:

```text
DATABASE_URL

JWT_SECRET

JWT_REFRESH_SECRET

OPENAI_API_KEY
```

Không hardcode.

---

# 20. QUY TẮC CODE STYLE

## TypeScript Strict Mode

Bắt buộc:

```json
{
  "strict": true
}
```

---

## Không dùng any

Sai:

```ts
data: any
```

Đúng:

```ts
data: User
```

---

## Naming

Entity:

```text
User
Profile
Match
Conversation
Message
```

Service:

```text
UserService
MatchService
ChatService
```

Controller:

```text
UserController
MatchController
ChatController
```

---

# 21. QUY TẮC FLUTTER

Cấu trúc:

```text
lib/

core/

features/

shared/

routes/
```

---

Feature Example:

```text
features/

auth/

profile/

matching/

chat/

ai/
```

---

State Management:

```text
Riverpod
```

---

Networking:

```text
Dio
```

---

# 22. QUY TẮC GIT

Branch:

```text
main

develop

feature/*
```

Ví dụ:

```text
feature/auth

feature/chat

feature/matching
```

---

Commit:

```text
feat:

fix:

refactor:

docs:
```

Ví dụ:

```text
feat: add authentication module

feat: implement chat websocket

fix: message seen status bug
```

---

# 23. QUY TẮC MVP V1

Chỉ triển khai:

* Auth
* Profile
* Interest
* Personality
* Matching
* Chat
* AI Assistant

Không triển khai:

* Payment
* Subscription
* Video Call
* Livestream
* Event Dating

---

# 24. ĐỊNH NGHĨA HOÀN THÀNH

Mọi chức năng được xem là hoàn thành khi:

* Entity hoàn thành
* DTO hoàn thành
* Service hoàn thành
* Controller hoàn thành
* Validation hoàn thành
* Test API thành công
* Swagger hoạt động

Chỉ khi đạt đủ các điều kiện trên mới được đánh dấu DONE.
