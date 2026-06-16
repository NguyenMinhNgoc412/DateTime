# 04_CHAT.md

# FEATURE SPECIFICATION - CHAT MODULE

Version: MVP V1

Status: Approved

Priority: Critical

---

# 1. MỤC TIÊU

Chat Module chịu trách nhiệm:

* Nhắn tin giữa hai người đã Match
* Gửi ảnh
* Gửi Voice Message
* Real-time Communication
* Quản lý cuộc trò chuyện

Chat chỉ được sử dụng khi Match thành công.

---

# 2. PHẠM VI MVP V1

Bao gồm:

✅ Text Message

✅ Image Message

✅ Voice Message

✅ WebSocket Realtime

✅ Read Status

✅ Conversation List

✅ Message History

Không bao gồm:

❌ Delete Message

❌ Recall Message

❌ Edit Message

❌ Group Chat

❌ Video Call

❌ Voice Call

❌ Message Reaction

❌ Message Reply

❌ Message Forward

---

# 3. ĐỊNH NGHĨA

## Conversation

Cuộc trò chuyện giữa hai User.

---

## Message

Tin nhắn thuộc một Conversation.

---

## Sender

Người gửi tin nhắn.

---

## Receiver

Người nhận tin nhắn.

---

# 4. ĐIỀU KIỆN CHAT

Chỉ User đã Match mới được chat.

---

Flow:

User A

↓

Like User B

↓

User B Like User A

↓

Match Created

↓

Conversation Created

↓

Chat Enabled

---

Nếu chưa Match:

403 Forbidden

---

# 5. CONVERSATION

Một Match chỉ có một Conversation.

---

Quan hệ:

```text
Match 1 --- 1 Conversation
```

---

Một Conversation có nhiều Message.

```text
Conversation 1 --- N Messages
```

---

# 6. MESSAGE TYPES

Enum:

```text
TEXT
IMAGE
VOICE
```

---

# 7. MESSAGE STATUS

Enum:

```text
SENT
DELIVERED
READ
```

---

## SENT

Tin nhắn đã lưu thành công.

---

## DELIVERED

Người nhận đã nhận được tin nhắn.

---

## READ

Người nhận đã xem tin nhắn.

---

# 8. CREATE CONVERSATION

Conversation được tạo tự động khi Match.

---

Không tạo Conversation thủ công.

---

# 9. LIST CONVERSATIONS

## Endpoint

GET /conversations

---

## Authentication

JWT Required

---

## Response

```json
{
  "success": true,
  "data": [
    {
      "conversationId": "",
      "matchId": "",
      "user": {
        "id": "",
        "displayName": "",
        "avatarUrl": ""
      },
      "lastMessage": "",
      "lastMessageAt": ""
    }
  ]
}
```

---

# 10. GET CONVERSATION DETAIL

## Endpoint

GET /conversations/:conversationId

---

## Authentication

JWT Required

---

## Validation

User phải thuộc Conversation.

---

Nếu không thuộc:

403 Forbidden

---

# 11. GET MESSAGES

## Endpoint

GET /conversations/:conversationId/messages

---

## Authentication

JWT Required

---

## Pagination

Cursor Pagination

---

## Query

```text
cursor
limit
```

---

## Default

```text
limit = 50
```

---

## Max

```text
limit = 100
```

---

# 12. SEND TEXT MESSAGE

## Endpoint

POST /messages/text

---

## Authentication

JWT Required

---

## Request

```json
{
  "conversationId": "",
  "content": "Xin chào"
}
```

---

## Validation

content:

* Required
* Không được rỗng
* Max 2000 ký tự

---

## Xử lý

1. Kiểm tra Conversation tồn tại
2. Kiểm tra quyền truy cập
3. Tạo Message
4. Broadcast WebSocket
5. Cập nhật Last Message

---

# 13. SEND IMAGE MESSAGE

## Endpoint

POST /messages/image

---

## Authentication

JWT Required

---

## Validation

Định dạng:

```text
image/jpeg
image/png
image/webp
```

---

Dung lượng:

```text
≤ 10 MB
```

---

MVP:

Lưu Binary trực tiếp trong Database.

---

V2:

Chuyển sang S3 / MinIO.

---

# 14. SEND VOICE MESSAGE

## Endpoint

POST /messages/voice

---

## Authentication

JWT Required

---

## Validation

Định dạng:

```text
audio/mpeg
audio/mp3
audio/wav
audio/ogg
```

---

Dung lượng:

```text
≤ 20 MB
```

---

Thời lượng tối đa:

```text
5 phút
```

---

MVP:

Lưu Binary trực tiếp trong Database.

---

V2:

Cloud Storage.

---

# 15. READ MESSAGE

## Endpoint

POST /messages/read

---

## Authentication

JWT Required

---

## Request

```json
{
  "conversationId": ""
}
```

---

## Xử lý

Tất cả Message chưa đọc:

```text
SENT
↓
READ
```

---

Broadcast WebSocket.

---

# 16. WEBSOCKET

Protocol:

```text
WebSocket
```

---

Path:

```text
/ws/chat
```

---

Authentication:

JWT

---

# 17. WEBSOCKET EVENTS

## Client → Server

### send_message

```json
{
  "conversationId": "",
  "content": "",
  "type": "TEXT"
}
```

---

### mark_read

```json
{
  "conversationId": ""
}
```

---

### typing_start

```json
{
  "conversationId": ""
}
```

---

### typing_stop

```json
{
  "conversationId": ""
}
```

---

## Server → Client

### message_created

```json
{
  "messageId": "",
  "conversationId": ""
}
```

---

### message_read

```json
{
  "conversationId": ""
}
```

---

### typing_started

```json
{
  "conversationId": "",
  "userId": ""
}
```

---

### typing_stopped

```json
{
  "conversationId": "",
  "userId": ""
}
```

---

### user_online

```json
{
  "userId": ""
}
```

---

### user_offline

```json
{
  "userId": ""
}
```

---

# 18. ONLINE STATUS

MVP:

Hỗ trợ.

---

Enum:

```text
ONLINE
OFFLINE
```

---

Lưu bằng:

```text
Redis
```

---

Không lưu Database.

---

# 19. DATABASE TABLES

conversations

messages

matches

users

---

# 20. DATABASE CONSTRAINTS

## conversations.match_id

UNIQUE

NOT NULL

FOREIGN KEY → matches.id

---

## messages.conversation_id

NOT NULL

FOREIGN KEY → conversations.id

---

## messages.sender_id

NOT NULL

FOREIGN KEY → users.id

---

## messages.type

NOT NULL

ENUM

```text
TEXT
IMAGE
VOICE
```

---

## messages.status

NOT NULL

ENUM

```text
SENT
DELIVERED
READ
```

---

# 21. MESSAGE STORAGE

TEXT

```text
content
```

---

IMAGE

```text
binary_data
mime_type
file_size
```

---

VOICE

```text
binary_data
mime_type
duration_seconds
file_size
```

---

# 22. RATE LIMIT

Text Message

```text
60 message/phút
```

---

Image Message

```text
20 ảnh/phút
```

---

Voice Message

```text
10 voice/phút
```

---

# 23. ERROR CODES

400 Validation Error

401 Unauthorized

403 Forbidden

404 Conversation Not Found

409 Invalid State

413 Payload Too Large

429 Too Many Requests

500 Internal Server Error

---

# 24. EDGE CASES

## Gửi tin nhắn vào Conversation không thuộc quyền

403 Forbidden

---

## Gửi Text rỗng

400 Bad Request

---

## Upload ảnh > 10 MB

413 Payload Too Large

---

## Upload Voice > 20 MB

413 Payload Too Large

---

## Voice > 5 phút

400 Bad Request

---

## User chưa Match

403 Forbidden

---

## Conversation không tồn tại

404 Not Found

---

# 25. FUTURE FEATURES (V2)

* Delete Message
* Recall Message
* Edit Message
* Reply Message
* Forward Message
* Reaction
* Voice Call
* Video Call
* Group Chat
* End-to-End Encryption

```
```
