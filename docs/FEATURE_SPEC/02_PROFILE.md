# FEATURE SPECIFICATION - PROFILE MODULE

Version: MVP V1

Status: Approved

Priority: High

---

# 1. MỤC TIÊU

Profile Module chịu trách nhiệm:

* Quản lý hồ sơ người dùng
* Quản lý ảnh hồ sơ
* Quản lý thông tin cá nhân
* Cung cấp dữ liệu cho Matching
* Cung cấp dữ liệu cho AI Suggest

Profile là dữ liệu cốt lõi của toàn bộ hệ thống.

---

# 2. PHẠM VI MVP V1

Bao gồm:

✅ Xem hồ sơ cá nhân

✅ Cập nhật hồ sơ

✅ Upload ảnh

✅ Xóa ảnh

✅ Đổi ảnh đại diện

✅ Quản lý sở thích

Không bao gồm:

❌ Verification Badge

❌ Video Profile

❌ Story

❌ Instagram Integration

❌ Spotify Integration

❌ Hidden Profile

❌ Incognito Mode

---

# 3. USER FLOW

Register

↓

Create Empty Profile

↓

Update Profile

↓

Upload Photos

↓

Add Interests

↓

Available For Matching

---

# 4. QUAN HỆ DỮ LIỆU

Một User chỉ có một Profile.

```text
User 1 --- 1 Profile
```

Một Profile có nhiều ảnh.

```text
Profile 1 --- N Photos
```

Một Profile có nhiều sở thích.

```text
Profile N --- N Interests
```

---

# 5. PROFILE FIELDS

## display_name

Tên hiển thị.

Bắt buộc.

### Validation

* Min: 2 ký tự
* Max: 50 ký tự

---

## gender

Giới tính.

Bắt buộc.

### Enum

* MALE
* FEMALE
* OTHER

---

## birth_date

Ngày sinh.

Bắt buộc.

### Validation

Tuổi tối thiểu:

18 tuổi

Nếu dưới 18 tuổi:

403 Forbidden

---

## bio

Giới thiệu bản thân.

Không bắt buộc.

### Validation

* Min: 0
* Max: 500 ký tự

---

## height_cm

Chiều cao.

Không bắt buộc.

### Validation

100 → 250 cm

---

## occupation

Nghề nghiệp.

Không bắt buộc.

### Validation

0 → 100 ký tự

---

## education

Học vấn.

Không bắt buộc.

### Validation

0 → 100 ký tự

---

## city

Thành phố hiện tại.

Bắt buộc.

### Validation

2 → 100 ký tự

Ví dụ:

* Hồ Chí Minh
* Hà Nội
* Đà Nẵng

---

## latitude

Vĩ độ.

Bắt buộc để Matching.

### Validation

-90 → 90

Ví dụ:

10.7769

---

## longitude

Kinh độ.

Bắt buộc để Matching.

### Validation

-180 → 180

Ví dụ:

106.7009

---

## avatar_url

Ảnh đại diện.

Không bắt buộc.

Ảnh đại diện phải nằm trong danh sách ảnh của User.

---

# 6. ĐIỀU KIỆN THAM GIA MATCHING

User chỉ được xuất hiện trong danh sách đề xuất khi:

✓ display_name có dữ liệu

✓ gender có dữ liệu

✓ birth_date có dữ liệu

✓ latitude có dữ liệu

✓ longitude có dữ liệu

✓ Có ít nhất 1 ảnh

---

Nếu thiếu một trong các điều kiện trên:

Không xuất hiện trong Matching.

Không được đưa vào danh sách đề xuất.

---

# 7. GET MY PROFILE

## Endpoint

GET /profiles/me

## Authentication

JWT Required

---

## Response

```json
{
  "success": true,
  "data": {
    "id": "",
    "displayName": "",
    "gender": "MALE",
    "birthDate": "1998-01-01",
    "bio": "",
    "heightCm": 170,
    "occupation": "",
    "education": "",
    "city": "",
    "latitude": 10.7769,
    "longitude": 106.7009,
    "avatarUrl": ""
  }
}
```

---

# 8. UPDATE PROFILE

## Endpoint

PATCH /profiles/me

## Authentication

JWT Required

---

## Request

```json
{
  "displayName": "Ngọc",
  "gender": "MALE",
  "birthDate": "1998-01-01",
  "bio": "Xin chào",
  "heightCm": 170,
  "occupation": "Developer",
  "education": "Đại học",
  "city": "Hồ Chí Minh",
  "latitude": 10.7769,
  "longitude": 106.7009
}
```

---

## Business Rules

Chỉ cập nhật các trường được gửi lên.

Không ghi đè toàn bộ Profile.

---

# 9. PHOTO RULES

Bảng:

photos

---

Một User:

Tối đa 6 ảnh.

---

Một User:

Tối thiểu 0 ảnh.

---

Để tham gia Matching:

Tối thiểu 1 ảnh.

---

# 10. UPLOAD PHOTO

## Endpoint

POST /photos

## Authentication

JWT Required

---

## Validation

Dung lượng tối đa:

10MB

---

Định dạng:

* image/jpeg
* image/png
* image/webp

---

Tối đa:

6 ảnh / User

---

Nếu upload ảnh thứ 7:

409 Conflict

---

# 11. DELETE PHOTO

## Endpoint

DELETE /photos/:id

## Authentication

JWT Required

---

## Business Rules

Chỉ chủ sở hữu được xóa.

---

Nếu ảnh đang là avatar:

avatar_url = null

---

# 12. CHANGE AVATAR

## Endpoint

PATCH /profiles/avatar

## Authentication

JWT Required

---

## Request

```json
{
  "photoId": ""
}
```

---

## Business Rules

Ảnh phải thuộc User hiện tại.

Nếu không:

403 Forbidden

---

# 13. INTERESTS

User có thể chọn nhiều sở thích.

Ví dụ:

* Du lịch
* Game
* Gym
* Đọc sách
* Âm nhạc

---

Quan hệ:

```text
Profile N --- N Interests
```

---

# 14. PROFILE COMPLETENESS

Chỉ dùng để hiển thị.

Không lưu trong Database.

---

Các tiêu chí:

* display_name
* gender
* birth_date
* city
* latitude
* longitude
* bio
* ít nhất 1 ảnh

---

Ví dụ:

80%

100%

---

# 15. DATABASE TABLES

* profiles
* photos
* interests
* profile_interests

---

# 16. DATABASE CONSTRAINTS

## profiles.user_id

* UNIQUE
* NOT NULL
* FOREIGN KEY → users.id

---

## photos.profile_id

* NOT NULL
* FOREIGN KEY → profiles.id

---

## photos.sort_order

Unique trong phạm vi profile.

---

## photos.is_avatar

BOOLEAN

DEFAULT FALSE

---

# 17. ERROR CODES

400 Validation Error

401 Unauthorized

403 Forbidden

404 Not Found

409 Conflict

500 Internal Server Error

---

# 18. EDGE CASES

## Upload ảnh thứ 7

409 Conflict

---

## Xóa ảnh của người khác

403 Forbidden

---

## Đổi avatar bằng ảnh của người khác

403 Forbidden

---

## Dưới 18 tuổi

403 Forbidden

---

## display_name quá dài

400 Bad Request

---

## latitude không hợp lệ

400 Bad Request

---

## longitude không hợp lệ

400 Bad Request

---

# 19. FUTURE FEATURES (V2)

* Verification Badge
* Video Profile
* Story
* Spotify Integration
* Instagram Integration
* Profile View History
* Hidden Profile
* Incognito Mode
