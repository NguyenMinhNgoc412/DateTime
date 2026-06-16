# ERD - AI MATCHMAKING DATING APP

## 1. Mục tiêu

Tài liệu này mô tả cấu trúc dữ liệu của toàn bộ hệ thống.

Bao gồm:

* Thiết kế đầy đủ cho sản phẩm dài hạn.
* Các bảng sẽ triển khai trong MVP V1.
* Quan hệ giữa các bảng.

---

# 2. ERD TỔNG THỂ

```text
User
│
├── Profile
├── Photo
├── Interest
├── Preference
├── PersonalityAnswer
├── Like
├── Match
├── Conversation
├── Message
├── Report
├── Subscription
└── Verification

Match
│
└── Conversation

Conversation
│
└── Message

Message
│
└── Attachment

Subscription
│
├── Plan
└── Payment
```

---

# 3. USER DOMAIN

## users

Lưu thông tin đăng nhập.

| Cột           | Kiểu      |
| ------------- | --------- |
| id            | UUID      |
| email         | VARCHAR   |
| password_hash | VARCHAR   |
| provider      | VARCHAR   |
| role          | VARCHAR   |
| status        | VARCHAR   |
| is_verified   | BOOLEAN   |
| created_at    | TIMESTAMP |
| updated_at    | TIMESTAMP |
| last_login_at | TIMESTAMP |

---

## profiles

Thông tin hồ sơ cá nhân.

| Cột               | Kiểu         |
| ----------------- | ---------    |
| id                | UUID         |
| user_id           | UUID         |
| display_name      | VARCHAR      |
| gender            | VARCHAR      |
| birthday          | DATE         |
| city              | VARCHAR(100) |
| latitude          | DECIMAL(10,8)|
| longitude         | DECIMAL(11,8)|
| occupation        | VARCHAR      |
| bio               | TEXT         |
| height            | INTEGER      |
| education         | VARCHAR      |
| relationship_goal | VARCHAR      |
| created_at        | TIMESTAMP    |
| updated_at        | TIMESTAMP    |

### Quan hệ

```text
User 1 --- 1 Profile
```

---

## photos

Ảnh hồ sơ.

| Cột        | Kiểu      |
| ---------- | --------- |
| id         | UUID      |
| user_id    | UUID      |
| file_data  | BYTEA     |
| mime_type  | VARCHAR   |
| sort_order | INTEGER   |
| created_at | TIMESTAMP |
| is_avatar  | BOOLEAN DEFAULT FALSE |

### Quan hệ

```text
User 1 --- N Photo
```

---

# 4. INTEREST DOMAIN

## interests

Danh sách sở thích hệ thống.

| Cột  |
| ---- |
| id   |
| name |

Ví dụ:

* Du lịch
* Công nghệ
* Thể thao
* Âm nhạc

---

## user_interests

Quan hệ nhiều-nhiều.

| Cột         |
| ----------- |
| user_id     |
| interest_id |

### Quan hệ

```text
User N --- N Interest
```

---

# 5. PERSONALITY DOMAIN

## personality_questions

Danh sách câu hỏi.

| Cột        |
| ---------- |
| id         |
| content    |
| category   |
| created_at |

---

## personality_answers

Câu trả lời người dùng.

| Cột         |
| ----------- |
| id          |
| user_id     |
| question_id |
| answer      |
| created_at  |

### Quan hệ

```text
User 1 --- N PersonalityAnswer

Question 1 --- N PersonalityAnswer
```

---

# 6. MATCHING DOMAIN

## likes

Lưu lượt thích.

| Cột          |
| ------------ |
| id           |
| from_user_id |
| to_user_id   |
| created_at   |

---

## matches

Lưu kết quả ghép đôi.

| Cột                 |
| ------------------- |
| id                  |
| user_a_id           |
| user_b_id           |
| compatibility_score |
| status              |
| created_at          |

### Status

```text
PENDING
MATCHED
REJECTED
```

### Quan hệ

```text
User 1 --- N Match
```

---

# 7. CHAT DOMAIN

## conversations

Cuộc trò chuyện.

| Cột        |
| ---------- |
| id         |
| match_id   |
| created_at |

### Quan hệ

```text
Match 1 --- 1 Conversation
```

---

## messages

Tin nhắn.

| Cột             | Kiểu      |
| --------------- | --------- |
| id              | UUID      |
| conversation_id | UUID      |
| sender_id       | UUID      |
| message_type    | VARCHAR   |
| content         | TEXT      |
| file_data       | BYTEA     |
| file_name       | VARCHAR   |
| mime_type       | VARCHAR   |
| is_seen         | BOOLEAN   |
| created_at      | TIMESTAMP |

### Message Type

```text
TEXT
IMAGE
VOICE
```

### Quan hệ

```text
Conversation 1 --- N Message

User 1 --- N Message
```

---

# 8. AI DOMAIN

## ai_requests

Lưu lịch sử yêu cầu AI.

| Cột          |
| ------------ |
| id           |
| user_id      |
| request_type |
| prompt       |
| created_at   |

---

## ai_responses

Lưu phản hồi AI.

| Cột        |
| ---------- |
| id         |
| request_id |
| response   |
| created_at |

### Request Type

```text
BIO

ICE_BREAKER

REPLY_SUGGESTION

COMPATIBILITY
```

---

# 9. MODERATION DOMAIN

## reports

Báo cáo người dùng.

| Cột              |
| ---------------- |
| id               |
| reporter_id      |
| reported_user_id |
| reason           |
| status           |
| created_at       |

### Status

```text
PENDING
REVIEWED
RESOLVED
```

---

## blocks

Chặn người dùng.

| Cột             |
| --------------- |
| id              |
| blocker_id      |
| blocked_user_id |
| created_at      |

---

# 10. VERIFICATION DOMAIN

## verifications

Xác thực tài khoản.

| Cột               |
| ----------------- |
| id                |
| user_id           |
| verification_type |
| status            |
| created_at        |

### Verification Type

```text
EMAIL

PHONE

FACE
```

---

# 11. SUBSCRIPTION DOMAIN

## plans

Các gói dịch vụ.

| Cột           |
| ------------- |
| id            |
| name          |
| price         |
| duration_days |

Ví dụ:

```text
FREE
PLUS
PREMIUM
```

---

## subscriptions

| Cột        |
| ---------- |
| id         |
| user_id    |
| plan_id    |
| start_date |
| end_date   |
| status     |

---

## payments

| Cột             |
| --------------- |
| id              |
| subscription_id |
| amount          |
| provider        |
| status          |
| created_at      |

---

# 12. MVP V1 TABLES

Các bảng sẽ triển khai ngay trong MVP.

```text
users

profiles

photos

interests

user_interests

personality_questions

personality_answers

likes

matches

conversations

messages
```

---

# 13. BẢNG ĐỂ GIAI ĐOẠN SAU

Chưa triển khai ở MVP.

```text
reports

blocks

verifications

plans

subscriptions

payments

ai_requests

ai_responses
```

---

# 14. QUAN HỆ CHÍNH

```text
User
 ├── Profile (1-1)
 ├── Photo (1-N)
 ├── Interest (N-N)
 ├── PersonalityAnswer (1-N)
 ├── Like (1-N)
 ├── Match (1-N)
 └── Message (1-N)

Match
 └── Conversation (1-1)

Conversation
 └── Message (1-N)
```

---

# 15. GHI CHÚ MVP

Media hiện tại:

* Ảnh lưu bằng BYTEA
* Voice lưu bằng BYTEA

Tương lai:

```text
file_data
↓
media_url
```

Không thay đổi logic nghiệp vụ.
