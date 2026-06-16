# 06_DATABASE_SCHEMA_V2.1.sql

## DOMAIN MVP V1

### AUTH

users
refresh_tokens

### PROFILE

profiles
user_preferences
photos

### INTEREST

interests
user_interests

### PERSONALITY

personality_questions
personality_answers

### MATCHING

likes
matches
match_details

### CHAT

conversations
messages

### AI

ai_requests
ai_responses

### NOTIFICATION

notifications
user_devices

---

# ENUMS

user_role

```sql
USER
ADMIN
```

user_status

```sql
ACTIVE
INACTIVE
BANNED
```

gender_type

```sql
MALE
FEMALE
OTHER
```

relationship_goal_type

```sql
FRIENDSHIP
CASUAL
SERIOUS
MARRIAGE
```

match_status

```sql
PENDING
MATCHED
REJECTED
```

message_type

```sql
TEXT
IMAGE
VOICE
```

notification_type

```sql
MATCH_CREATED
NEW_MESSAGE
PROFILE_LIKED
SYSTEM
```

---

# TABLE users

```sql
id UUID PK

email VARCHAR(255) UNIQUE

password_hash VARCHAR(255)

provider VARCHAR(50)

role user_role

status user_status

is_verified BOOLEAN

last_login_at TIMESTAMP

created_at TIMESTAMP

updated_at TIMESTAMP
```

---

# TABLE refresh_tokens

```sql
id UUID PK

user_id UUID FK users

token VARCHAR(500)

expires_at TIMESTAMP

revoked BOOLEAN

created_at TIMESTAMP
```

---

# TABLE profiles

```sql
id UUID PK

user_id UUID UNIQUE FK users

display_name VARCHAR(100)

gender gender_type

birthday DATE

city VARCHAR(100)

latitude DECIMAL(10,8)

longitude DECIMAL(11,8)

occupation VARCHAR(150)

bio TEXT

height INTEGER

education VARCHAR(150)

relationship_goal relationship_goal_type

drinking VARCHAR(50)

smoking VARCHAR(50)

created_at TIMESTAMP

updated_at TIMESTAMP
```

---

# TABLE user_preferences

```sql
id UUID PK

user_id UUID UNIQUE FK users

target_gender gender_type

min_age INTEGER

max_age INTEGER

max_distance_km INTEGER

created_at TIMESTAMP

updated_at TIMESTAMP
```

---

# TABLE photos

```sql
id UUID PK

user_id UUID FK users

media_url TEXT

mime_type VARCHAR(100)

sort_order INTEGER

is_avatar BOOLEAN

created_at TIMESTAMP
```

---

# TABLE interests

```sql
id UUID PK

name VARCHAR(100) UNIQUE

created_at TIMESTAMP
```

---

# TABLE user_interests

```sql
user_id UUID FK users

interest_id UUID FK interests

PRIMARY KEY (
 user_id,
 interest_id
)
```

---

# TABLE personality_questions

```sql
id UUID PK

content TEXT

category VARCHAR(100)

created_at TIMESTAMP
```

---

# TABLE personality_answers

```sql
id UUID PK

user_id UUID FK users

question_id UUID FK personality_questions

answer INTEGER

created_at TIMESTAMP

UNIQUE(
 user_id,
 question_id
)
```

---

# TABLE likes

```sql
id UUID PK

from_user_id UUID FK users

to_user_id UUID FK users

created_at TIMESTAMP

UNIQUE(
 from_user_id,
 to_user_id
)
```

---

# TABLE matches

```sql
id UUID PK

user_a_id UUID FK users

user_b_id UUID FK users

compatibility_score INTEGER

status match_status

created_at TIMESTAMP

UNIQUE(
 user_a_id,
 user_b_id
)
```

QUY TẮC:

```text
user_a_id < user_b_id
```

---

# TABLE match_details

```sql
id UUID PK

match_id UUID UNIQUE

personality_score INTEGER

interest_score INTEGER

goal_score INTEGER

distance_score INTEGER

created_at TIMESTAMP
```

---

# TABLE conversations

```sql
id UUID PK

match_id UUID UNIQUE

last_message_id UUID

last_message_at TIMESTAMP

created_at TIMESTAMP
```

---

# TABLE messages

```sql
id UUID PK

conversation_id UUID

sender_id UUID

reply_to_message_id UUID

message_type message_type

content TEXT

media_url TEXT

file_name VARCHAR(255)

mime_type VARCHAR(100)

is_seen BOOLEAN

deleted_at TIMESTAMP

created_at TIMESTAMP
```

---

# TABLE ai_requests

```sql
id UUID PK

user_id UUID

request_type VARCHAR(100)

prompt TEXT

created_at TIMESTAMP
```

---

# TABLE ai_responses

```sql
id UUID PK

request_id UUID

response TEXT

created_at TIMESTAMP
```

---

# TABLE notifications

```sql
id UUID PK

user_id UUID

type notification_type

title VARCHAR(255)

content TEXT

is_read BOOLEAN

created_at TIMESTAMP
```

---

# TABLE user_devices

```sql
id UUID PK

user_id UUID

device_type VARCHAR(20)

device_token TEXT

created_at TIMESTAMP

updated_at TIMESTAMP
```

---

# DOMAIN V2

message_reactions

report_categories

reports

blocks

audit_logs

---

# DOMAIN V3

verifications

plans

subscriptions

payments

---

# INDEX BẮT BUỘC

```sql
profiles(user_id)

profiles(gender)

profiles(city)

profiles(relationship_goal)

profiles(latitude)

profiles(longitude)

likes(from_user_id)

likes(to_user_id)

matches(user_a_id)

matches(user_b_id)

messages(sender_id)

messages(
 conversation_id,
 created_at DESC
)

notifications(user_id)

refresh_tokens(user_id)

refresh_tokens(token)
```

---

# STORAGE STRATEGY

MVP:

```text
MinIO
```

Production:

```text
Cloudflare R2
```

Database:

```sql
media_url TEXT
```

KHÔNG sử dụng:

```sql
BYTEA
```

cho ảnh và voice.

---

# SCALABILITY READY

Thiết kế hỗ trợ:

```text
Docker
Redis
BullMQ
Socket.IO Redis Adapter
PostgreSQL Replica
Cloudflare R2
Kubernetes
```

mà không cần thay đổi schema.
