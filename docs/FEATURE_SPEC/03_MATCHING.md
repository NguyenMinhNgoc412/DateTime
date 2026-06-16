# FEATURE SPECIFICATION - MATCHING MODULE

Version: MVP V1

Status: Approved

Priority: Critical

---

# 1. MỤC TIÊU

Matching Module chịu trách nhiệm:

* Đề xuất người dùng
* Like người dùng
* Pass người dùng
* Tạo Match
* Danh sách Match

Đây là tính năng cốt lõi của ứng dụng.

---

# 2. PHẠM VI MVP V1

Bao gồm:

✅ Discover Users

✅ Like User

✅ Pass User

✅ Match User

✅ List Matches

Không bao gồm:

❌ AI Matching

❌ Machine Learning

❌ Super Like

❌ Boost Profile

❌ Rewind

❌ Premium Filters

---

# 3. ĐỊNH NGHĨA

## Like

Người dùng thể hiện sự quan tâm.

---

## Pass

Người dùng bỏ qua hồ sơ.

---

## Match

Hai người cùng Like nhau.

---

## Candidate

Người được đưa vào danh sách đề xuất.

---

# 4. ĐIỀU KIỆN THAM GIA MATCHING

User phải:

* ACTIVE
* Có Profile
* Có display_name
* Có gender
* Có birth_date
* Có latitude
* Có longitude
* Có ít nhất 1 ảnh

---

Nếu không đạt điều kiện:

Không được đưa vào Discover.

---

# 5. DISCOVER USERS

## Endpoint

GET /matching/discover

---

## Authentication

JWT Required

---

## Mục đích

Lấy danh sách hồ sơ đề xuất.

---

## Không hiển thị

Chính mình.

---

Không hiển thị:

User đã Like.

---

Không hiển thị:

User đã Pass.

---

Không hiển thị:

User đã Match.

---

Không hiển thị:

User bị Ban.

---

Không hiển thị:

User bị Delete.

---

# 6. DISCOVER FILTER

MVP V1

Hệ thống lọc theo:

* Giới tính mong muốn
* Khoảng cách
* Độ tuổi

---

## Distance

Mặc định:

50 km

---

## Age Range

Mặc định:

18 → 99

---

# 7. COMPATIBILITY SCORE

MVP V1

Chỉ dùng để sắp xếp.

Không hiển thị cho User.

---

## Công thức

Interest Match

*

Personality Match

*

Distance Score

---

## Interest Score

Tối đa:

50 điểm

---

Ví dụ:

```text
Bạn:
Game
Gym
Travel

Đối phương:
Game
Travel
Music
```

Trùng:

* Game
* Travel

Score cao hơn.

---

## Personality Score

Tối đa:

30 điểm

---

Dựa trên:

personality_answers

---

## Distance Score

Tối đa:

20 điểm

---

Khoảng cách càng gần:

Điểm càng cao.

---

# 8. LIKE USER

## Endpoint

POST /matching/like

---

## Request

```json
{
  "targetUserId": ""
}
```

---

## Validation

Không được Like chính mình.

---

Nếu target không tồn tại:

404

---

Nếu đã Like:

409

---

# 9. LIKE FLOW

User A Like User B

↓

Kiểm tra B đã Like A chưa

---

Nếu chưa:

Tạo Like

↓

Done

---

Nếu rồi:

Tạo Match

↓

Tạo Conversation

↓

Gửi Notification

↓

Done

---

# 10. PASS USER

## Endpoint

POST /matching/pass

---

## Request

```json
{
  "targetUserId": ""
}
```

---

## Validation

Không được Pass chính mình.

---

Nếu đã Pass:

409

---

# 11. PASS RULES

Pass không tạo Match.

---

User bị Pass:

Không xuất hiện lại trong Discover.

---

MVP V1:

Pass là vĩnh viễn.

---

V2:

Có thể Rewind.

---

# 12. MATCH CREATION

Match được tạo khi:

```text
A Like B

AND

B Like A
```

---

# 13. MATCH TABLE

Bảng:

matches

---

Một Match chỉ tồn tại một lần.

---

Ví dụ:

```text
user_a = 1
user_b = 2
```

Không cho phép:

```text
user_a = 2
user_b = 1
```

tạo thêm bản ghi khác.

---

Unique:

(user_a_id, user_b_id)

---

# 14. CREATE CONVERSATION

Sau khi Match:

Tự động tạo:

conversation

---

Để hai User chat ngay lập tức.

---

# 15. LIST MATCHES

## Endpoint

GET /matches

---

## Authentication

JWT Required

---

## Response

Danh sách người đã Match.

---

Bao gồm:

* User
* Avatar
* Last Message
* Match Time

---

# 16. UNMATCH

MVP V1

Chưa hỗ trợ.

---

V2 sẽ bổ sung.

---

# 17. DATABASE TABLES

swipes

matches

conversations

personality_answers

profile_interests

profiles

---

# 18. SWIPE TYPES

LIKE

PASS

---

# 19. DATABASE CONSTRAINTS

## swipes

Một User chỉ được Swipe một lần với một User.

---

Unique:

```sql
(user_id, target_user_id)
```

---

## matches

Unique:

```sql
(user_a_id, user_b_id)
```

---

# 20. NOTIFICATION EVENTS

## New Match

Gửi:

NEW_MATCH

---

## Match Created

WebSocket Event:

```text
match_created
```

---

# 21. ERROR CODES

400 Validation Error

401 Unauthorized

403 Forbidden

404 User Not Found

409 Already Swiped

500 Internal Server Error

---

# 22. EDGE CASES

## Like chính mình

400

---

## Pass chính mình

400

---

## Like User không tồn tại

404

---

## Pass User không tồn tại

404

---

## Like lần 2

409

---

## Pass lần 2

409

---

## Match đã tồn tại

Không tạo Match mới.

---

# 23. FUTURE FEATURES (V2)

* Super Like
* Rewind
* Unmatch
* Boost Profile
* AI Matching
* Smart Recommendation
* Premium Filters
* Compatibility Percentage

```
```
