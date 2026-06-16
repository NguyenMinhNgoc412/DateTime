# USE CASE DOCUMENT

# 1. GIỚI THIỆU

Tài liệu mô tả toàn bộ luồng nghiệp vụ của ứng dụng hẹn hò AI.

---

# ACTORS

## User

Người dùng ứng dụng.

---

## Admin

Quản trị hệ thống.

---

## AI Service

Dịch vụ AI hỗ trợ người dùng.

---

# USER JOURNEY

```text
Đăng ký
    ↓

Xác thực

    ↓

Tạo hồ sơ

    ↓

Thêm ảnh

    ↓

Chọn sở thích

    ↓

Trả lời câu hỏi tính cách

    ↓

Nhận đề xuất

    ↓

Like

    ↓

Match

    ↓

Chat

    ↓

Sử dụng AI
```

---

# UC01 - ĐĂNG KÝ

Actor:

```text
User
```

Mô tả:

```text
Người dùng tạo tài khoản mới.
```

Luồng chính:

```text
1. Nhập email
2. Nhập mật khẩu
3. Đăng ký
4. Tạo User
5. Trả access token
```

Kết quả:

```text
User được tạo.
```

---

# UC02 - ĐĂNG NHẬP

Actor:

```text
User
```

Luồng:

```text
1. Nhập email
2. Nhập mật khẩu
3. Xác thực
4. Sinh Access Token
5. Sinh Refresh Token
```

---

# UC03 - LÀM MỚI TOKEN

Actor:

```text
User
```

Luồng:

```text
1. Gửi Refresh Token
2. Kiểm tra token
3. Sinh Access Token mới
```

---

# UC04 - ĐĂNG XUẤT

Actor:

```text
User
```

Luồng:

```text
1. Chọn Logout
2. Revoke Refresh Token
3. Kết thúc phiên
```

---

# UC05 - TẠO HỒ SƠ

Actor:

```text
User
```

Luồng:

```text
1. Nhập tên hiển thị
2. Chọn giới tính
3. Chọn ngày sinh
4. Nhập bio
5. Lưu hồ sơ
```

---

# UC06 - CẬP NHẬT HỒ SƠ

Actor:

```text
User
```

Có thể cập nhật:

```text
Tên
Bio
Nghề nghiệp
Chiều cao
Học vấn
Mục tiêu quan hệ
```

---

# UC07 - THÊM ẢNH

Actor:

```text
User
```

Luồng:

```text
1. Chọn ảnh
2. Upload
3. Lưu media_url
4. Hiển thị ảnh
```

---

# UC08 - ĐẶT ẢNH ĐẠI DIỆN

Actor:

```text
User
```

Luồng:

```text
1. Chọn ảnh
2. Đặt làm avatar
3. is_avatar = true
```

---

# UC09 - CHỌN SỞ THÍCH

Actor:

```text
User
```

Ví dụ:

```text
Du lịch
Âm nhạc
Game
Gym
Đọc sách
```

---

# UC10 - TRẢ LỜI CÂU HỎI TÍNH CÁCH

Actor:

```text
User
```

Luồng:

```text
1. Hiển thị câu hỏi
2. Chọn đáp án
3. Lưu personality_answers
```

---

# UC11 - CẬP NHẬT PREFERENCE

Actor:

```text
User
```

Thiết lập:

```text
Giới tính muốn tìm

Tuổi tối thiểu

Tuổi tối đa

Khoảng cách tối đa
```

---

# UC12 - XEM DANH SÁCH ĐỀ XUẤT

Actor:

```text
User
```

Luồng:

```text
1. AI Matching
2. Tính điểm tương thích
3. Trả danh sách
```

Kết quả:

```text
Top hồ sơ phù hợp
```

---

# UC13 - LIKE NGƯỜI DÙNG

Actor:

```text
User
```

Luồng:

```text
1. Like
2. Tạo Like
```

---

# UC14 - BỎ QUA

Actor:

```text
User
```

Luồng:

```text
1. Swipe Left
2. Bỏ qua hồ sơ
```

---

# UC15 - MATCH

Actor:

```text
System
```

Điều kiện:

```text
A Like B

B Like A
```

Kết quả:

```text
Tạo Match
Tạo Conversation
```

---

# UC16 - XEM DANH SÁCH MATCH

Actor:

```text
User
```

Kết quả:

```text
Danh sách người đã match
```

---

# UC17 - GỬI TIN NHẮN TEXT

Actor:

```text
User
```

Luồng:

```text
1. Nhập nội dung
2. Gửi
3. WebSocket
4. Người nhận nhận được
```

---

# UC18 - GỬI ẢNH CHAT

Actor:

```text
User
```

Luồng:

```text
1. Chọn ảnh
2. Upload
3. Gửi message IMAGE
```

---

# UC19 - GỬI VOICE CHAT

Actor:

```text
User
```

Luồng:

```text
1. Ghi âm
2. Upload
3. Gửi message VOICE
```

---

# UC20 - ĐỌC TIN NHẮN

Actor:

```text
User
```

Luồng:

```text
1. Mở hội thoại
2. Đánh dấu đã xem
```

---

# UC21 - REPLY TIN NHẮN

Actor:

```text
User
```

Luồng:

```text
1. Chọn message
2. Reply
3. Lưu reply_to_message_id
```

---

# UC22 - XÓA TIN NHẮN

Actor:

```text
User
```

Luồng:

```text
1. Delete
2. deleted_at được cập nhật
```

---

# UC23 - NHẬN THÔNG BÁO MATCH

Actor:

```text
System
```

Sự kiện:

```text
Match mới
```

---

# UC24 - NHẬN THÔNG BÁO TIN NHẮN

Actor:

```text
System
```

Sự kiện:

```text
Tin nhắn mới
```

---

# UC25 - AI GỢI Ý CÂU HỎI

Actor:

```text
User
```

Luồng:

```text
1. Nhấn AI Suggest
2. Gửi context
3. AI sinh câu hỏi
4. Trả kết quả
```

---

# UC26 - AI GỢI Ý TRẢ LỜI

Actor:

```text
User
```

Luồng:

```text
1. Chọn AI Reply
2. Gửi nội dung chat
3. AI tạo gợi ý
4. Trả về
```

---

# UC27 - XEM THÔNG BÁO

Actor:

```text
User
```

Luồng:

```text
1. Mở Notification
2. Xem danh sách
3. Đánh dấu đã đọc
```

---

# UC28 - CHẶN NGƯỜI DÙNG (V2)

Actor:

```text
User
```

Kết quả:

```text
Không nhận tin nhắn
Không hiển thị profile
```

---

# UC29 - BÁO CÁO NGƯỜI DÙNG (V2)

Actor:

```text
User
```

Lý do:

```text
Spam
Quấy rối
Tài khoản giả
```

---

# UC30 - QUẢN LÝ NGƯỜI DÙNG (ADMIN)

Actor:

```text
Admin
```

Chức năng:

```text
Khóa tài khoản

Mở khóa tài khoản

Xem báo cáo
```

---

# MVP V1

```text
UC01 → UC27
```

---

# V2

```text
UC28
UC29
UC30
```
