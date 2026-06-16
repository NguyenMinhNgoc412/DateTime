# 08_SWAGGER_STRUCTURE.md

# BASE URL

```text
/api/v1
```

---

# AUTH MODULE

Tag:

```text
Auth
```

---

## POST /auth/register

Đăng ký tài khoản

Request:

```json
{
  "email": "user@gmail.com",
  "password": "123456"
}
```

Response:

```json
{
  "accessToken": "",
  "refreshToken": ""
}
```

---

## POST /auth/login

Đăng nhập

Request:

```json
{
  "email": "user@gmail.com",
  "password": "123456"
}
```

Response:

```json
{
  "accessToken": "",
  "refreshToken": ""
}
```

---

## POST /auth/refresh

Làm mới token

Request:

```json
{
  "refreshToken": ""
}
```

---

## POST /auth/logout

Yêu cầu:

```text
JWT
```

Response:

```json
{
  "success": true
}
```

---

# PROFILE MODULE

Tag:

```text
Profiles
```

---

## GET /profiles/me

Lấy hồ sơ hiện tại

---

## PUT /profiles/me

Cập nhật hồ sơ

Request:

```json
{
  "displayName": "",
  "gender": "",
  "birthday": "",
  "city": "",
  "latitude": 0,
  "longitude": 0,
  "occupation": "",
  "bio": "",
  "height": 170,
  "education": "",
  "relationshipGoal": ""
}
```

---

## GET /profiles/:userId

Xem hồ sơ người khác

---

# PREFERENCE MODULE

Tag:

```text
Preferences
```

---

## GET /preferences/me

---

## PUT /preferences/me

Request:

```json
{
  "targetGender": "FEMALE",
  "minAge": 20,
  "maxAge": 30,
  "maxDistanceKm": 50
}
```

---

# PHOTO MODULE

Tag:

```text
Photos
```

---

## POST /photos

Upload ảnh

Multipart:

```text
file
```

Response:

```json
{
  "id": "",
  "mediaUrl": ""
}
```

---

## GET /photos/me

Danh sách ảnh

---

## PATCH /photos/:photoId/avatar

Đặt avatar

---

## DELETE /photos/:photoId

Xóa ảnh

---

# INTEREST MODULE

Tag:

```text
Interests
```

---

## GET /interests

Danh sách sở thích

---

## PUT /interests/me

Request:

```json
{
  "interestIds": []
}
```

---

# PERSONALITY MODULE

Tag:

```text
Personality
```

---

## GET /personality/questions

Danh sách câu hỏi

---

## POST /personality/answers

Request:

```json
{
  "questionId": "",
  "answer": 4
}
```

---

## GET /personality/answers/me

---

# MATCHING MODULE

Tag:

```text
Matching
```

---

## GET /matching/suggestions

Danh sách gợi ý

Query:

```text
page
limit
```

Response:

```json
{
  "items": [],
  "total": 0
}
```

---

## POST /matching/like

Request:

```json
{
  "targetUserId": ""
}
```

Response:

```json
{
  "matched": true
}
```

---

## POST /matching/pass

Request:

```json
{
  "targetUserId": ""
}
```

---

## GET /matching/matches

Danh sách match

---

## GET /matching/matches/:matchId

Chi tiết match

---

# CHAT MODULE

Tag:

```text
Chat
```

---

## GET /conversations

Danh sách hội thoại

---

## GET /conversations/:conversationId/messages

Query:

```text
page
limit
```

---

## POST /messages

Tin nhắn text

Request:

```json
{
  "conversationId": "",
  "content": "hello"
}
```

---

## POST /messages/image

Multipart:

```text
file
conversationId
```

---

## POST /messages/voice

Multipart:

```text
file
conversationId
```

---

## PATCH /messages/:messageId/read

Đánh dấu đã đọc

---

## DELETE /messages/:messageId

Thu hồi tin nhắn

---

# AI MODULE

Tag:

```text
AI
```

---

## POST /ai/suggest-question

Request:

```json
{
  "conversationId": ""
}
```

Response:

```json
{
  "suggestion": ""
}
```

---

## POST /ai/suggest-reply

Request:

```json
{
  "conversationId": "",
  "messageId": ""
}
```

Response:

```json
{
  "suggestion": ""
}
```

---

## POST /ai/improve-bio

Request:

```json
{
  "bio": ""
}
```

Response:

```json
{
  "improvedBio": ""
}
```

---

# NOTIFICATION MODULE

Tag:

```text
Notifications
```

---

## GET /notifications

Danh sách thông báo

---

## PATCH /notifications/:notificationId/read

Đánh dấu đã đọc

---

## PATCH /notifications/read-all

Đọc tất cả

---

# DEVICE MODULE

Tag:

```text
Devices
```

---

## POST /devices/register

Request:

```json
{
  "deviceType": "ANDROID",
  "deviceToken": ""
}
```

---

## DELETE /devices/:deviceId

Xóa thiết bị

---

# ADMIN MODULE (V2)

Tag:

```text
Admin
```

---

## GET /admin/users

Danh sách user

---

## GET /admin/users/:userId

Chi tiết user

---

## PATCH /admin/users/:userId/ban

Khóa tài khoản

---

## PATCH /admin/users/:userId/unban

Mở khóa tài khoản

---

## GET /admin/reports

Danh sách report

---

# WEBSOCKET

Namespace:

```text
/chat
```

Authentication:

```text
JWT
```

---

## Event: join_conversation

Payload:

```json
{
  "conversationId": ""
}
```

---

## Event: leave_conversation

Payload:

```json
{
  "conversationId": ""
}
```

---

## Event: send_message

Payload:

```json
{
  "conversationId": "",
  "messageId": ""
}
```

---

## Event: receive_message

Payload:

```json
{
  "message": {}
}
```

---

## Event: message_seen

Payload:

```json
{
  "messageId": ""
}
```

---

## Event: typing

Payload:

```json
{
  "conversationId": ""
}
```

---

## Event: stop_typing

Payload:

```json
{
  "conversationId": ""
}
```

---

# SWAGGER RULES

* Sử dụng OpenAPI 3.0
* Mọi endpoint phải có DTO
* Mọi endpoint phải có Response DTO
* Mọi endpoint bảo mật phải có Bearer Auth
* Validation bằng class-validator
* Response format thống nhất

```json
{
  "success": true,
  "data": {},
  "message": ""
}
```
