# ERD - AI MATCHMAKING DATING APP

## 1. Mục tiêu

Tài liệu này mô tả cấu trúc dữ liệu của toàn bộ hệ thống.

Bao gồm:

* Thiết kế đầy đủ cho sản phẩm dài hạn.
* Các bảng sẽ triển khai trong MVP V1.
* Quan hệ giữa các bảng.

---

# 2. ERD TỔNG THỂ

# CẬP NHẬT ERD V2 (STARTUP READY)

## USER DOMAIN

### users

| Cột           | Kiểu      |
| ------------- | --------- |
| id            | UUID      |
| email         | VARCHAR   |
| password_hash | VARCHAR   |
| provider      | VARCHAR   |
| role          | VARCHAR   |
| status        | VARCHAR   |
| is_verified   | BOOLEAN   |
| last_login_at | TIMESTAMP |
| created_at    | TIMESTAMP |
| updated_at    | TIMESTAMP |

---

### profiles

| Cột               | Kiểu          |
| ----------------- | ------------- |
| id                | UUID          |
| user_id           | UUID          |
| display_name      | VARCHAR       |
| gender            | VARCHAR       |
| birthday          | DATE          |
| city              | VARCHAR       |
| latitude          | DECIMAL(10,8) |
| longitude         | DECIMAL(11,8) |
| occupation        | VARCHAR       |
| bio               | TEXT          |
| height            | INTEGER       |
| education         | VARCHAR       |
| relationship_goal | VARCHAR       |
| drinking          | VARCHAR       |
| smoking           | VARCHAR       |
| created_at        | TIMESTAMP     |
| updated_at        | TIMESTAMP     |

---

### user_preferences

Dùng cho AI Matching.

| Cột             | Kiểu      |
| --------------- | --------- |
| id              | UUID      |
| user_id         | UUID      |
| target_gender   | VARCHAR   |
| min_age         | INTEGER   |
| max_age         | INTEGER   |
| max_distance_km | INTEGER   |
| created_at      | TIMESTAMP |
| updated_at      | TIMESTAMP |

Quan hệ:

```text
User 1 --- 1 UserPreference
```

---

### photos

| Cột        | Kiểu      |
| ---------- | --------- |
| id         | UUID      |
| user_id    | UUID      |
| file_data  | BYTEA     |
| mime_type  | VARCHAR   |
| sort_order | INTEGER   |
| is_avatar  | BOOLEAN   |
| created_at | TIMESTAMP |

---

### user_devices

Chuẩn bị cho Push Notification.

| Cột          | Kiểu      |
| ------------ | --------- |
| id           | UUID      |
| user_id      | UUID      |
| device_type  | VARCHAR   |
| device_token | TEXT      |
| created_at   | TIMESTAMP |
| updated_at   | TIMESTAMP |

---

# INTEREST DOMAIN

### interests

| id |
| name |

---

### user_interests

| user_id |
| interest_id |

---

# PERSONALITY DOMAIN

### personality_questions

| id |
| content |
| category |
| created_at |

---

### personality_answers

| id |
| user_id |
| question_id |
| answer |
| created_at |

UNIQUE:

```text
(user_id, question_id)
```

---

# MATCHING DOMAIN

### likes

| id |
| from_user_id |
| to_user_id |
| created_at |

UNIQUE:

```text
(from_user_id, to_user_id)
```

---

### matches

| id |
| user_a_id |
| user_b_id |
| compatibility_score |
| status |
| created_at |

UNIQUE:

```text
(user_a_id, user_b_id)
```

Quy tắc:

```text
user_a_id luôn nhỏ hơn user_b_id
```

---

### match_details

Giải thích điểm tương thích.

| Cột               | Kiểu      |
| ----------------- | --------- |
| id                | UUID      |
| match_id          | UUID      |
| personality_score | INTEGER   |
| interest_score    | INTEGER   |
| goal_score        | INTEGER   |
| distance_score    | INTEGER   |
| created_at        | TIMESTAMP |

---

# CHAT DOMAIN

### conversations

| Cột             | Kiểu      |
| --------------- | --------- |
| id              | UUID      |
| match_id        | UUID      |
| last_message_id | UUID      |
| last_message_at | TIMESTAMP |
| created_at      | TIMESTAMP |

---

### messages

| Cột                 | Kiểu      |
| ------------------- | --------- |
| id                  | UUID      |
| conversation_id     | UUID      |
| sender_id           | UUID      |
| reply_to_message_id | UUID      |
| message_type        | VARCHAR   |
| content             | TEXT      |
| file_data           | BYTEA     |
| file_name           | VARCHAR   |
| mime_type           | VARCHAR   |
| is_seen             | BOOLEAN   |
| deleted_at          | TIMESTAMP |
| created_at          | TIMESTAMP |

Message Type:

```text
TEXT
IMAGE
VOICE
```

---

### message_reactions

(V2)

| Cột        | Kiểu      |
| ---------- | --------- |
| id         | UUID      |
| message_id | UUID      |
| user_id    | UUID      |
| reaction   | VARCHAR   |
| created_at | TIMESTAMP |

---

# AI DOMAIN

### ai_requests

| id |
| user_id |
| request_type |
| prompt |
| created_at |

---

### ai_responses

| id |
| request_id |
| response |
| created_at |

---

# NOTIFICATION DOMAIN

### notifications

| Cột        | Kiểu      |
| ---------- | --------- |
| id         | UUID      |
| user_id    | UUID      |
| type       | VARCHAR   |
| title      | VARCHAR   |
| content    | TEXT      |
| is_read    | BOOLEAN   |
| created_at | TIMESTAMP |

Ví dụ:

```text
MATCH_CREATED
NEW_MESSAGE
PROFILE_LIKED
```

---

# MODERATION DOMAIN

### report_categories

| id |
| name |

Ví dụ:

```text
SPAM
FAKE_ACCOUNT
HARASSMENT
INAPPROPRIATE_CONTENT
```

---

### reports

| id |
| reporter_id |
| reported_user_id |
| category_id |
| reason |
| status |
| created_at |

---

### blocks

| id |
| blocker_id |
| blocked_user_id |
| created_at |

---

### audit_logs

| id |
| user_id |
| action |
| entity_type |
| entity_id |
| created_at |

---

# VERIFICATION DOMAIN

### verifications

| id |
| user_id |
| verification_type |
| status |
| created_at |

Verification Type:

```text
EMAIL
PHONE
FACE
SELFIE
ID_CARD
```

---

# SUBSCRIPTION DOMAIN

### plans

| id |
| name |
| price |
| duration_days |

---

### subscriptions

| id |
| user_id |
| plan_id |
| start_date |
| end_date |
| status |

---

### payments

| id |
| subscription_id |
| amount |
| provider |
| status |
| created_at |

---

# MVP V1 TABLES

```text
users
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

ai_requests
ai_responses
```

---

# V2 TABLES

```text
notifications
user_devices
message_reactions
reports
report_categories
blocks
audit_logs
```

---

# V3 TABLES

```text
verifications
plans
subscriptions
payments
```
