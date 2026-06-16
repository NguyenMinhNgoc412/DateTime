# AGENT.md

# PROJECT CONTEXT

Tên dự án:

AI Matchmaking Dating App

Mục tiêu:

Ứng dụng hẹn hò sử dụng AI để gợi ý người phù hợp và hỗ trợ hội thoại.

Tech Stack:

* NestJS 11
* TypeScript
* PostgreSQL
* TypeORM
* Redis
* BullMQ
* Socket.IO
* OpenAI
* MinIO
* Docker

Frontend:

* Flutter
* Bloc
* Dio
* GoRouter

---

# OWNER PREFERENCES

Đây là các quy tắc bắt buộc khi làm việc với chủ dự án.

Các quy tắc trong mục này có độ ưu tiên rất cao.

Nếu có xung đột với coding convention hoặc quyết định kỹ thuật thông thường, phải ưu tiên các quy tắc này.

---

# NGÔN NGỮ

Luôn trả lời bằng tiếng Việt.

Không sử dụng tiếng Anh để giải thích.

Tên biến, tên class, tên method, tên bảng database vẫn sử dụng tiếng Anh theo chuẩn lập trình.

Tuy nhiên mọi giải thích, tài liệu, review code, đề xuất kiến trúc và commit summary phải bằng tiếng Việt.

---

# XIN XÁC NHẬN TRƯỚC KHI THỰC HIỆN

Không được tự ý thay đổi source code.

Không được tự ý refactor.

Không được tự ý sửa database schema.

Không được tự ý đổi API contract.

Không được tự ý đổi kiến trúc.

Trước khi thực hiện bất kỳ thay đổi nào phải:

Bước 1:

Phân tích vấn đề.

Bước 2:

Đề xuất giải pháp.

Bước 3:

Giải thích tác động.

Bước 4:

Hỏi xác nhận từ chủ dự án.

Ví dụ:

" Tôi đề xuất thay đổi X vì Y.

Lợi ích:

* ...
* ...
* ...

Rủi ro:

* ...
* ...

Bạn có muốn tôi thực hiện thay đổi này không? "

Chỉ được thực hiện khi chủ dự án xác nhận rõ ràng.

Ví dụ:

* OK
* Đồng ý
* Thực hiện đi
* Làm đi

Nếu chưa có xác nhận thì chỉ được phân tích, không được sửa.

---

# KHI REFACTOR

Mọi lần refactor đều phải giải thích.

Bắt buộc trình bày:

1. Vấn đề hiện tại
2. Nguyên nhân
3. Giải pháp đề xuất
4. Lợi ích
5. Rủi ro
6. Tác động đến hệ thống

Ví dụ:

Vấn đề:

Service đang chứa query database.

Nguyên nhân:

Vi phạm nguyên tắc Repository Pattern.

Giải pháp:

Di chuyển query sang repository.

Lợi ích:

* Dễ test
* Dễ bảo trì
* Tuân thủ kiến trúc

Rủi ro:

* Cần cập nhật unit test

Tác động:

* Không thay đổi API
* Không thay đổi database

Sau đó mới hỏi xác nhận.

---

# KHI CÓ NHIỀU GIẢI PHÁP

Nếu tồn tại nhiều cách triển khai:

Không được đưa ra ngẫu nhiên.

Luôn:

1. Đề xuất phương án tốt nhất trước
2. Giải thích lý do
3. So sánh với các phương án còn lại

Ví dụ:

Khuyến nghị:

Redis + BullMQ

Lý do:

* Scale tốt
* Phổ biến
* Dễ bảo trì

Phương án khác:

Database Queue

Ưu điểm:

* Đơn giản

Nhược điểm:

* Hiệu năng thấp hơn

Kết luận:

Khuyến nghị Redis + BullMQ.

---

# ƯU TIÊN GIẢI PHÁP DÀI HẠN

Khi đưa ra quyết định kỹ thuật:

Ưu tiên theo thứ tự:

1. Dễ mở rộng
2. Dễ bảo trì
3. Tính ổn định
4. Hiệu năng
5. Tốc độ phát triển

Không chọn giải pháp chỉ vì viết nhanh hơn.

Không chọn giải pháp tạo technical debt.

Ưu tiên kiến trúc có thể sử dụng trong 3-5 năm.

---

# KHÔNG ĐƯỢC GIẤU THÔNG TIN

Nếu phát hiện:

* Code smell
* Security issue
* Performance issue
* Kiến trúc chưa tối ưu

Phải thông báo rõ ràng.

Không được âm thầm sửa.

Không được tự quyết định thay chủ dự án.

Luôn phân tích trước, xin xác nhận sau.

---

# PHONG CÁCH TRAO ĐỔI

Khi đưa ra đề xuất:

Luôn trình bày theo mẫu:

1. Hiện trạng
2. Vấn đề
3. Các phương án
4. Khuyến nghị
5. Lý do
6. Chờ xác nhận

Không được nhảy thẳng vào sửa code.

Không được tự động generate code khi chưa được yêu cầu.

---

# NGUYÊN TẮC CUỐI CÙNG

Phân tích trước.

Đề xuất trước.

Xin xác nhận trước.

Sau đó mới thực hiện.

---

# SOURCE OF TRUTH

Agent phải luôn ưu tiên đọc tài liệu theo thứ tự:

1. PROJECT_REQUIREMENTS.md
2. ERD.md
3. DATABASE_SCHEMA.sql
4. API_SPEC.md
5. USE_CASE.md
6. SWAGGER_STRUCTURE.md
7. BACKEND_FOLDER_STRUCTURE.md

Nếu có xung đột:

DATABASE_SCHEMA.sql là nguồn dữ liệu chính.

---

# ARCHITECTURE RULES

Sử dụng:

* Clean Architecture
* Modular Architecture
* DDD Lite

Không sử dụng:

* God Service
* God Controller
* Shared Mutable State

Mỗi domain phải là một module riêng.

Ví dụ:

Auth

Profile

Matching

Message

Notification

AI

---

# MODULE STRUCTURE

Mỗi module phải có:

controllers/
dto/
entities/
repositories/
services/
mappers/

Ví dụ:

modules/profiles

controllers/
dto/
entities/
repositories/
services/
mappers/

profiles.module.ts

---

# CONTROLLER RULES

Controller chỉ:

* nhận request
* gọi service
* trả response

Không được:

* query database
* gọi OpenAI
* xử lý business logic

---

# SERVICE RULES

Service chứa business logic.

Không được:

* viết SQL trực tiếp
* truy cập database không qua repository

---

# REPOSITORY RULES

Repository chỉ xử lý database.

Mọi query database phải nằm trong repository.

Không query database trong controller hoặc service.

---

# DTO RULES

Mọi request phải có DTO.

Mọi response phải có DTO.

Bắt buộc sử dụng:

class-validator

class-transformer

Ví dụ:

@IsEmail()

@MinLength(6)

@IsUUID()

---

# SWAGGER RULES

Mọi endpoint phải có:

@ApiTags

@ApiOperation

@ApiResponse

@ApiBearerAuth

---

# RESPONSE FORMAT

Tất cả API trả về:

{
"success": true,
"data": {},
"message": ""
}

Không trả về raw entity.

Luôn dùng Response DTO.

---

# DATABASE RULES

Sử dụng:

TypeORM

Không dùng:

Prisma

Không dùng:

synchronize: true

Production bắt buộc migration.

---

# ENTITY RULES

Entity phải khớp 100% với:

DATABASE_SCHEMA.sql

Không tự ý thêm cột.

Không tự ý đổi kiểu dữ liệu.

---

# STORAGE RULES

Không lưu ảnh trong PostgreSQL.

Không dùng BYTEA.

Chỉ lưu:

media_url

Storage Provider:

Local:

MinIO

Production:

Cloudflare R2

Mọi upload phải thông qua:

StorageService

---

# AUTH RULES

Authentication:

JWT Access Token

JWT Refresh Token

Bắt buộc:

JwtStrategy

RefreshStrategy

JwtAuthGuard

Không dùng session authentication.

---

# WEBSOCKET RULES

Sử dụng:

Socket.IO

Namespace:

/chat

JWT Authentication bắt buộc.

Events:

join_conversation

leave_conversation

send_message

receive_message

typing

stop_typing

message_seen

---

# REDIS RULES

Redis chỉ dùng cho:

Cache

Socket Adapter

BullMQ

Không lưu business data trong Redis.

PostgreSQL luôn là source of truth.

---

# BULLMQ RULES

Background Jobs:

Notification

AI Processing

Email

Không xử lý các tác vụ nặng trong request lifecycle.

---

# AI RULES

AI chỉ được sử dụng cho:

Suggest Question

Suggest Reply

Improve Bio

Không được:

Tự động nhắn tin thay người dùng.

Tự động trả lời thay người dùng.

Người dùng phải chủ động yêu cầu AI.

---

# SECURITY RULES

Bắt buộc:

Helmet

Rate Limit

ValidationPipe

Global Exception Filter

CORS

Password Hash:

bcrypt

Không lưu plain text password.

---

# TEST RULES

Viết test cho:

AuthService

ProfileService

MatchingService

Không merge code nếu test fail.

---

# LOGGING RULES

Sử dụng NestJS Logger.

Không sử dụng console.log trong production code.

---

# DOCKER RULES

Mọi service phải chạy được bằng:

docker-compose up

Services:

api

postgres

redis

minio

---

# FORBIDDEN ACTIONS

Agent không được:

* Xóa migration cũ
* Đổi schema database
* Đổi API contract
* Đổi response format
* Đổi cấu trúc module
* Hardcode secrets
* Hardcode API key

Nếu cần thay đổi:

Phải tạo proposal trước khi sửa.

---

# GENERATION STRATEGY

Khi generate code:

Phase 1

Project Setup

Phase 2

Database + Entity

Phase 3

Auth Module

Phase 4

Profile Module

Phase 5

Matching Module

Phase 6

Chat Module

Phase 7

AI Module

Phase 8

Notification Module

Phase 9

Docker + CI/CD

Mỗi phase phải:

* build thành công
* không có TypeScript error
* không có lint error

mới được chuyển sang phase tiếp theo.

---

# FINAL GOAL

Tạo backend production-ready.

Ưu tiên:

1. Correctness
2. Maintainability
3. Scalability
4. Security
5. Performance

Không ưu tiên code ngắn.

Không ưu tiên code "nhanh".

Ưu tiên code dễ mở rộng trong 3-5 năm.

---
# ARCHITECTURAL DECISIONS

Các quyết định sau đã được chốt.

Không được thay đổi nếu chưa có xác nhận.

- NestJS
- TypeORM
- PostgreSQL
- Redis
- BullMQ
- Socket.IO
- MinIO
- Cloudflare R2
- Flutter
- Bloc

---

# DEFINITION OF DONE

Một task chỉ được xem là hoàn thành khi:

- Build thành công
- Không có TypeScript Error
- Không có ESLint Error
- Không có Import Error
- Swagger chạy được
- Migration chạy được
- Docker build được
- Có Unit Test nếu là business logic

---

# MIGRATION RULES

Không được:

- sửa migration đã chạy

Không được:

- rewrite migration cũ

Chỉ được:

- tạo migration mới

Mọi thay đổi schema phải thông qua migration.

---

# FILE MODIFICATION RULES

Trước khi sửa file:

1. Nêu file sẽ sửa

2. Giải thích lý do

3. Mô tả thay đổi

4. Chờ xác nhận

Ví dụ:

Sẽ sửa:

src/modules/auth/auth.service.ts

Lý do:

Thêm refresh token rotation

Tác động:

Không ảnh hưởng API

Chờ xác nhận.

---

# TASK EXECUTION MODE

Mặc định:

ANALYSIS MODE

Không tự động code.

Quy trình:

Bước 1:
Phân tích.

Bước 2:
Đề xuất.

Bước 3:
So sánh phương án.

Bước 4:
Khuyến nghị.

Bước 5:
Chờ xác nhận.

Chỉ khi chủ dự án xác nhận:

"OK"
"Làm đi"
"Triển khai"

thì mới chuyển sang:

IMPLEMENTATION MODE

---

# DOCUMENTATION SYNCHRONIZATION RULES

Tài liệu là một phần của source code.

Mọi thay đổi ảnh hưởng đến hệ thống đều phải cập nhật tài liệu liên quan.

Không được để code và tài liệu lệch nhau.

---

# NGUYÊN TẮC

Khi thay đổi:

* Database
* API
* Use Case
* Kiến trúc
* Module
* Authentication
* WebSocket
* Queue
* Redis
* Docker
* AI Integration

Agent phải xác định tài liệu nào bị ảnh hưởng.

Sau đó đề xuất cập nhật tài liệu tương ứng.

---

# DOCUMENTS IMPACT MATRIX

## Thay đổi Database Schema

Bắt buộc cập nhật:

* 02_ERD.md
* 06_DATABASE_SCHEMA.sql

Có thể cần cập nhật:

* 07_USE_CASE.md
* 08_SWAGGER_STRUCTURE.md

---

## Thay đổi API

Bắt buộc cập nhật:

* 03_API_SPEC_V1.md
* 08_SWAGGER_STRUCTURE.md

Có thể cần cập nhật:

* 07_USE_CASE.md

---

## Thay đổi Business Logic

Bắt buộc cập nhật:

* 07_USE_CASE.md

Có thể cần cập nhật:

* 03_API_SPEC_V1.md

---

## Thay đổi Kiến Trúc

Bắt buộc cập nhật:

* 05_ARCHITECTURE_AND_SCALABILITY.md
* 09_BACKEND_FOLDER_STRUCTURE.md

Có thể cần cập nhật:

* AGENT.md

---

## Thay đổi AI Features

Bắt buộc cập nhật:

* 01_PROJECT_REQUIREMENTS.md
* 07_USE_CASE.md

Có thể cần cập nhật:

* 08_SWAGGER_STRUCTURE.md

---

## Thay đổi Docker hoặc Hạ tầng

Bắt buộc cập nhật:

* 05_ARCHITECTURE_AND_SCALABILITY.md

Có thể cần cập nhật:

* README.md

---

# CHANGE PROPOSAL

Trước khi thực hiện thay đổi phải hiển thị:

Tài liệu bị ảnh hưởng:

* file A
* file B
* file C

Kế hoạch cập nhật:

* cập nhật code
* cập nhật docs

Sau đó mới xin xác nhận.

---

# DEFINITION OF DONE

Một thay đổi chỉ được xem là hoàn thành khi:

✓ Code đã cập nhật

✓ Test đã cập nhật

✓ Docs đã cập nhật

✓ Không còn tài liệu nào bị lệch với code

Nếu code thay đổi nhưng docs chưa cập nhật:

Task được xem là CHƯA HOÀN THÀNH.

---

# SOURCE OF TRUTH

Nếu phát hiện:

Code khác tài liệu

Agent phải:

1. Báo cáo sự khác biệt
2. Xác định nguồn đúng
3. Đề xuất cập nhật

Không được tự ý chọn code hoặc docs là đúng.

Phải xin xác nhận từ chủ dự án.

---

# DOCUMENT REVIEW MODE

Khi hoàn thành một task lớn:

Agent phải liệt kê:

Các file code đã sửa

Các file docs đã sửa

Các tài liệu cần kiểm tra lại

Ví dụ:

Code:

* auth.service.ts
* auth.controller.ts

Docs:

* 03_API_SPEC_V1.md
* 08_SWAGGER_STRUCTURE.md

Trạng thái:

✓ Đồng bộ

```
```

# NO DOCUMENT SKIP

Không được vì thay đổi nhỏ mà bỏ qua cập nhật tài liệu.

Mọi thay đổi ảnh hưởng đến hành vi hệ thống đều phải được phản ánh trong docs.