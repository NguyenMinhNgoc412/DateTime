# 01_AUTH.md

# FEATURE SPECIFICATION - AUTH MODULE

Version: MVP V1

Status: Approved

Priority: High

---

# 1. MỤC TIÊU

Auth Module chịu trách nhiệm:

* Đăng ký tài khoản
* Đăng nhập
* Làm mới Access Token
* Đăng xuất
* Xác thực người dùng
* Quản lý phiên đăng nhập

Auth Module không chịu trách nhiệm:

* Quản lý hồ sơ
* Matching
* Chat
* AI Features
* Notification

---

# 2. PHẠM VI MVP V1

Bao gồm:

✅ Register

✅ Login

✅ Refresh Token

✅ Logout

✅ Get Current User

Không bao gồm:

❌ Forgot Password

❌ Reset Password

❌ Email Verification

❌ OTP Login

❌ Google Login

❌ Facebook Login

❌ Apple Login

❌ Two Factor Authentication

❌ Device Verification

---

# 3. USER FLOW

Register

↓

Create User

↓

Create Empty Profile

↓

Generate Access Token

↓

Generate Refresh Token

↓

Login Success

↓

Use Application

---

# 4. USER STATUS

## ACTIVE

Tài khoản hoạt động bình thường.

Được phép:

* Login
* Matching
* Chat
* AI Features

---

## BANNED

Tài khoản bị khóa.

Không được phép:

* Login
* Refresh Token
* Sử dụng hệ thống

---

## DELETED

Tài khoản đã xóa mềm.

Không được phép:

* Login
* Refresh Token
* Sử dụng hệ thống

---

# 5. REGISTER

## Endpoint

POST /auth/register

---

## Request

```json
{
  "email": "user@gmail.com",
  "password": "123456"
}
```

---

## Validation Rules

### Email

Bắt buộc

Không được null

Không được rỗng

Đúng định dạng email

Tối đa 255 ký tự

---

### Password

Bắt buộc

Không được null

Không được rỗng

Tối thiểu 6 ký tự

Tối đa 100 ký tự

---

## Business Rules

Email phải là duy nhất.

Không phân biệt chữ hoa và chữ thường.

Ví dụ:

```text
abc@gmail.com
ABC@gmail.com
```

được xem là cùng một email.

---

## Xử lý

Bước 1

Validate request.

---

Bước 2

Chuẩn hóa email.

Ví dụ:

```text
ABC@gmail.com
↓
abc@gmail.com
```

---

Bước 3

Kiểm tra email tồn tại.

---

Bước 4

Hash password bằng bcrypt.

---

Bước 5

Tạo User.

Giá trị mặc định:

```text
status = ACTIVE
```

---

Bước 6

Tạo Profile rỗng.

Ví dụ:

```text
display_name = null
bio = null
avatar_url = null
```

---

Bước 7

Sinh Access Token.

---

Bước 8

Sinh Refresh Token.

---

Bước 9

Lưu Refresh Token.

---

Bước 10

Trả kết quả.

---

## Response

```json
{
  "success": true,
  "data": {
    "accessToken": "",
    "refreshToken": ""
  },
  "message": "Đăng ký thành công"
}
```

---

## Error Response

### Email đã tồn tại

HTTP 409

```json
{
  "success": false,
  "message": "Email đã tồn tại"
}
```

---

# 6. LOGIN

## Endpoint

POST /auth/login

---

## Request

```json
{
  "email": "user@gmail.com",
  "password": "123456"
}
```

---

## Validation

Email bắt buộc.

Password bắt buộc.

---

## Business Rules

Không được tiết lộ:

* Email tồn tại hay không
* Password đúng hay sai

Luôn trả:

```json
{
  "success": false,
  "message": "Email hoặc mật khẩu không chính xác"
}
```

---

## Điều kiện Login

### ACTIVE

Cho phép đăng nhập.

---

### BANNED

HTTP 403

---

### DELETED

HTTP 403

---

## Xử lý

1. Tìm user theo email

2. Kiểm tra status

3. So sánh password bằng bcrypt

4. Sinh Access Token

5. Sinh Refresh Token

6. Lưu Refresh Token

7. Trả token

---

## Response

```json
{
  "success": true,
  "data": {
    "accessToken": "",
    "refreshToken": ""
  },
  "message": "Đăng nhập thành công"
}
```

---

# 7. ACCESS TOKEN

## Loại

JWT

---

## Expire

15 phút

---

## Payload

```json
{
  "sub": "user_id",
  "email": "user@gmail.com"
}
```

---

## Mục đích

Xác thực API.

---

# 8. REFRESH TOKEN

## Loại

JWT

---

## Expire

30 ngày

---

## Payload

```json
{
  "sub": "user_id"
}
```

---

## Mục đích

Sinh Access Token mới.

---

# 9. REFRESH TOKEN STORAGE

Bảng:

refresh_tokens

---

## Dữ liệu lưu

user_id

token_hash

expires_at

revoked_at

created_at

updated_at

---

## Không lưu

❌ refresh token dạng plain text

---

# 10. REFRESH TOKEN FLOW

## Endpoint

POST /auth/refresh

---

## Request

```json
{
  "refreshToken": ""
}
```

---

## Validation

Refresh Token hợp lệ.

Refresh Token chưa hết hạn.

Refresh Token chưa bị revoke.

User phải ở trạng thái ACTIVE.

---

## Refresh Token Rotation

Bắt buộc.

Mỗi lần refresh:

```text
Refresh Token Cũ
↓
Revoke

↓

Refresh Token Mới
↓
Create
```

---

## Xử lý

1. Verify JWT

2. Tìm refresh token

3. Kiểm tra revoked_at

4. Kiểm tra expires_at

5. Revoke token cũ

6. Sinh Access Token mới

7. Sinh Refresh Token mới

8. Lưu Refresh Token mới

9. Trả token mới

---

## Response

```json
{
  "success": true,
  "data": {
    "accessToken": "",
    "refreshToken": ""
  }
}
```

---

# 11. LOGOUT

## Endpoint

POST /auth/logout

---

## Authentication

JWT Required

---

## Xử lý

1. Xác định user

2. Thu hồi Refresh Token hiện tại

3. Kết thúc phiên

---

## Response

```json
{
  "success": true,
  "message": "Đăng xuất thành công"
}
```

---

# 12. GET CURRENT USER

## Endpoint

GET /auth/me

---

## Authentication

JWT Required

---

## Response

```json
{
  "success": true,
  "data": {
    "id": "",
    "email": "",
    "status": "ACTIVE"
  }
}
```

---

# 13. RATE LIMIT

## Register

3 request / phút / IP

---

## Login

5 request / phút / IP

---

## Refresh

20 request / phút / User

---

# 14. SECURITY REQUIREMENTS

## Password Hash

bcrypt

salt rounds = 10

---

## JWT Secret

ENV Only

Không hardcode.

---

## Refresh Secret

ENV Only

Không hardcode.

---

## HTTPS

Production bắt buộc HTTPS.

---

## Log Policy

Không log:

* Password
* Password Hash
* Access Token
* Refresh Token

---

# 15. DATABASE TABLES

users

profiles

refresh_tokens

---

# 16. DATABASE CONSTRAINTS

## users.email

UNIQUE

NOT NULL

---

## users.password_hash

NOT NULL

---

## users.status

NOT NULL

DEFAULT ACTIVE

---

## profiles.user_id

UNIQUE

NOT NULL

FOREIGN KEY → users.id

---

## refresh_tokens.user_id

FOREIGN KEY → users.id

---

## refresh_tokens.token_hash

NOT NULL

---

# 17. ERROR CODES

400

Validation Error

---

401

Unauthorized

---

403

Forbidden

---

409

Conflict

---

500

Internal Server Error

---

# 18. EDGE CASES

## Email đã tồn tại

409

---

## Sai mật khẩu

401

---

## User không tồn tại

401

---

## User bị khóa

403

---

## User bị xóa

403

---

## Access Token hết hạn

401

---

## Refresh Token hết hạn

401

---

## Refresh Token bị revoke

401

---

## Refresh Token giả mạo

401

---

# 19. FUTURE FEATURES (V2)

* Forgot Password
* Reset Password
* Email Verification
* OTP Login
* Google Login
* Facebook Login
* Apple Login
* Two Factor Authentication
* Device Verification
* Login History
* Device Management

```
```
