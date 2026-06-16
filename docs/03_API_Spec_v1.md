# API SPECIFICATION V1

## Mục tiêu

Tài liệu mô tả toàn bộ API cho MVP V1.

Bao gồm:

* Authentication
* User Profile
* Personality Test
* Matching
* Chat
* AI Assistant

---

# Base URL

```text
/api/v1
```

---

# Response Format

## Thành công

```json
{
  "success": true,
  "message": "Success",
  "data": {}
}
```

---

## Thất bại

```json
{
  "success": false,
  "message": "Error message",
  "data": null
}
```

---

# AUTH MODULE

## Đăng ký

POST /auth/register

### Request

```json
{
  "email": "user@gmail.com",
  "password": "12345678"
}
```

### Response

```json
{
  "accessToken": "...",
  "refreshToken": "..."
}
```

---

## Đăng nhập

POST /auth/login

### Request

```json
{
  "email": "user@gmail.com",
  "password": "12345678"
}
```

---

## Refresh Token

POST /auth/refresh

### Request

```json
{
  "refreshToken": "..."
}
```

---

## Lấy thông tin user hiện tại

GET /auth/me

Header:

```text
Authorization: Bearer TOKEN
```

---

# PROFILE MODULE

## Lấy hồ sơ của tôi

GET /profiles/me

---

## Cập nhật hồ sơ

PATCH /profiles/me

### Request

```json
{
  "displayName": "Nguyen Van A",
  "gender": "MALE",
  "birthday": "1998-01-01",
  "city": "Ha Noi",
  "occupation": "Developer",
  "bio": "Thích công nghệ và du lịch",
  "relationshipGoal": "SERIOUS"
}
```

---

## Upload ảnh

POST /profiles/photos

### Form Data

```text
file
```

---

## Xóa ảnh

DELETE /profiles/photos/:photoId

---

## Danh sách ảnh

GET /profiles/photos

---

# INTEREST MODULE

## Danh sách sở thích

GET /interests

---

## Chọn sở thích

POST /profiles/interests

### Request

```json
{
  "interestIds": [
    "uuid-1",
    "uuid-2"
  ]
}
```

---

# PERSONALITY MODULE

## Danh sách câu hỏi

GET /personality/questions

---

## Gửi câu trả lời

POST /personality/answers

### Request

```json
{
  "answers": [
    {
      "questionId": "uuid",
      "answer": 5
    }
  ]
}
```

---

## Kết quả personality

GET /personality/result

---

# MATCHING MODULE

## Lấy danh sách đề xuất

GET /matches/suggestions

### Response

```json
[
  {
    "userId": "uuid",
    "displayName": "Lan",
    "compatibilityScore": 92
  }
]
```

---

## Like người dùng

POST /matches/like

### Request

```json
{
  "targetUserId": "uuid"
}
```

---

## Danh sách match

GET /matches

---

## Chi tiết match

GET /matches/:id

---

# CHAT MODULE

## Danh sách cuộc trò chuyện

GET /conversations

---

## Chi tiết cuộc trò chuyện

GET /conversations/:id

---

## Danh sách tin nhắn

GET /conversations/:id/messages

### Query

```text
?page=1
&limit=20
```

---

## Gửi tin nhắn text

POST /messages

### Request

```json
{
  "conversationId": "uuid",
  "type": "TEXT",
  "content": "Xin chào"
}
```

---

## Gửi ảnh

POST /messages/image

### Form Data

```text
conversationId
file
```

---

## Gửi voice

POST /messages/voice

### Form Data

```text
conversationId
file
```

---

## Đánh dấu đã xem

PATCH /messages/:id/seen

---

# AI MODULE

AI chỉ hoạt động khi người dùng chủ động yêu cầu.

---

## Sinh Bio

POST /ai/generate-bio

### Request

```json
{
  "occupation": "Developer",
  "interests": [
    "Du lịch",
    "Công nghệ"
  ]
}
```

---

## Gợi ý bắt chuyện

POST /ai/ice-breaker

### Request

```json
{
  "targetUserId": "uuid"
}
```

---

## Gợi ý trả lời

POST /ai/reply-suggestion

### Request

```json
{
  "conversationId": "uuid"
}
```

---

## Phân tích tương thích

POST /ai/compatibility

### Request

```json
{
  "targetUserId": "uuid"
}
```

---

# ADMIN MODULE

## Dashboard

GET /admin/dashboard

---

## Danh sách người dùng

GET /admin/users

---

## Chi tiết người dùng

GET /admin/users/:id

---

## Khóa tài khoản

PATCH /admin/users/:id/ban

---

# WEBSOCKET SPECIFICATION

Namespace:

```text
/chat
```

Authentication:

```text
JWT Bearer Token
```

---

# ROOM

Định dạng:

```text
conversation:{conversationId}
```

Ví dụ:

```text
conversation:123
```

---

# CLIENT EVENTS

## send_message

```json
{
  "conversationId": "uuid",
  "type": "TEXT",
  "content": "Xin chào"
}
```

---

## seen_message

```json
{
  "messageId": "uuid"
}
```

---

## typing_start

```json
{
  "conversationId": "uuid"
}
```

---

## typing_stop

```json
{
  "conversationId": "uuid"
}
```

---

# SERVER EVENTS

## new_message

```json
{
  "message": {}
}
```

---

## message_seen

```json
{
  "messageId": "uuid"
}
```

---

## user_online

```json
{
  "userId": "uuid"
}
```

---

## user_offline

```json
{
  "userId": "uuid"
}
```

---

## typing

```json
{
  "userId": "uuid",
  "conversationId": "uuid"
}
```

---

# BUSINESS RULES

## Match

Chỉ được tạo Conversation khi:

```text
User A Like User B

và

User B Like User A
```

---

## Chat

Chỉ người dùng đã Match mới được chat.

---

## AI

AI không được tự động gửi tin nhắn.

AI không được tự động trả lời.

AI chỉ chạy khi người dùng gọi API AI.

---

# MVP DONE CRITERIA

Người dùng có thể:

* Đăng ký
* Đăng nhập
* Cập nhật hồ sơ
* Upload ảnh
* Làm Personality Test
* Nhận đề xuất ghép đôi
* Like người khác
* Match thành công
* Chat realtime
* Gửi ảnh
* Gửi voice
* Xem online status
* Xem seen status
* Sử dụng AI Assistant
