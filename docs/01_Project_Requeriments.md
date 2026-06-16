# ỨNG DỤNG HẸN HÒ AI MATCHMAKING

## 1. Tổng quan dự án

Xây dựng ứng dụng hẹn hò tập trung vào việc ghép đôi bằng AI thay vì cơ chế vuốt (swipe) truyền thống.

Mục tiêu:

* Tăng chất lượng ghép đôi.
* Giảm số lượng match ảo.
* Tăng tỷ lệ trò chuyện thực tế.
* Tăng tỷ lệ gặp mặt ngoài đời.

AI chỉ đóng vai trò hỗ trợ người dùng khi được yêu cầu, không tự động trò chuyện thay người dùng.

---

# 2. Công nghệ sử dụng

## Mobile

Flutter

Lý do:

* Một codebase cho Android và iOS.
* Phù hợp MVP.
* Tốc độ phát triển nhanh.

---

## Backend

NestJS

Lý do:

* TypeScript.
* Kiến trúc module rõ ràng.
* Hỗ trợ WebSocket tốt.
* Dễ mở rộng thành Microservice sau này.

---

## Database

PostgreSQL

Trong MVP:

* Ảnh lưu trực tiếp bằng BYTEA.
* Voice lưu trực tiếp bằng BYTEA.

Sau này:

* Chuyển sang AWS S3 hoặc Cloudflare R2.

---

## Realtime

Socket.IO

Sử dụng cho:

* Chat realtime.
* Online status.
* Seen status.
* Typing status.

---

## AI

OpenAI API

Sử dụng cho:

* Sinh Bio.
* Gợi ý mở đầu cuộc trò chuyện.
* Gợi ý trả lời.
* Phân tích độ tương thích.

AI chỉ được gọi khi người dùng bấm nút AI.

---

# 3. Phạm vi MVP V1

## Authentication

* Đăng ký
* Đăng nhập
* JWT Authentication
* Google Login
* Apple Login

---

## Hồ sơ cá nhân

Người dùng có thể:

* Cập nhật avatar
* Tải nhiều ảnh
* Cập nhật Bio
* Chọn sở thích
* Chọn mục tiêu quan hệ
* Cập nhật nghề nghiệp
* Cập nhật thành phố

---

## Personality Test

Người dùng trả lời bộ câu hỏi tính cách.

Ví dụ:

* Hướng nội hay hướng ngoại
* Thích du lịch hay ở nhà
* Muốn kết hôn hay tìm hiểu lâu dài
* Có muốn có con hay không

Kết quả:

* Điểm tính cách
* Hồ sơ tương thích

---

## AI Matching

AI dựa trên:

* Personality Test
* Sở thích
* Mục tiêu quan hệ
* Khoảng cách địa lý

Kết quả:

* Danh sách ghép đôi
* Điểm tương thích (%)

---

## Match

Người dùng:

* Like người khác
* Chấp nhận match

Sau khi match thành công:

* Tạo cuộc trò chuyện

---

## Chat Realtime

Hỗ trợ:

* Tin nhắn văn bản
* Tin nhắn ảnh
* Tin nhắn giọng nói
* Trạng thái online
* Trạng thái đã xem

---

## AI Assistant

Chỉ hoạt động khi người dùng yêu cầu.

Chức năng:

* Gợi ý bắt chuyện
* Gợi ý trả lời
* Gợi ý chủ đề mới
* Phân tích độ tương thích

---

# 4. Lộ trình sản phẩm

## V2

* Push Notification
* Typing Indicator
* Thu hồi tin nhắn
* Chặn người dùng
* Báo cáo người dùng

---

## V3

* Video Profile
* Voice Introduction
* AI Face Verification
* AI phát hiện tài khoản giả

---

## V4

* Premium Subscription
* Super Like
* Boost Profile
* Bộ lọc nâng cao

---

## V5

* Video Call
* Dating Event
* Group Dating
* AI Dating Coach

---

# 5. Kiến trúc hệ thống

Flutter App

↓

NestJS API

↓

Các Module

* Auth
* User
* Profile
* Personality
* Matching
* Chat
* AI

↓

PostgreSQL

---

# 6. Cấu trúc thư mục NestJS

src/

auth/

users/

profiles/

photos/

personality/

matching/

chat/

* chat.gateway.ts
* chat.service.ts
* chat.controller.ts

ai/

subscriptions/

payments/

reports/

admin/

common/

config/

database/

---

# 7. Domain Model

## User Domain

* User
* Profile
* Photo
* Interest
* Preference
* Verification

---

## Personality Domain

* Question
* Answer
* PersonalityResult

---

## Matching Domain

* Like
* Match
* Compatibility

---

## Chat Domain

* Conversation
* Message
* Attachment

---

## AI Domain

* AIRequest
* AIResponse
* AISuggestion

---

## Moderation Domain

* Report
* Block
* Verification

---

## Subscription Domain

* Plan
* Subscription
* Payment

---

# 8. Thiết kế Database

## users

* id
* email
* password_hash
* provider
* status
* is_verified
* created_at
* updated_at

---

## profiles

* id
* user_id
* display_name
* gender
* birthday
* city
* occupation
* bio
* height
* education
* relationship_goal
* created_at

---

## photos

* id
* user_id
* file_data (BYTEA)
* mime_type
* sort_order
* created_at

Sau này:

file_data

↓

media_url

---

## personality_questions

* id
* content
* category
* created_at

---

## personality_answers

* id
* user_id
* question_id
* answer
* created_at

---

## matches

* id
* user_a_id
* user_b_id
* compatibility_score
* status
* created_at

Trạng thái:

* PENDING
* MATCHED
* REJECTED

---

## conversations

* id
* match_id
* created_at

---

## messages

* id
* conversation_id
* sender_id
* message_type
* content
* file_data (BYTEA)
* file_name
* mime_type
* is_seen
* created_at

Loại tin nhắn:

* TEXT
* IMAGE
* VOICE

---

## reports

* id
* reporter_id
* reported_user_id
* reason
* created_at

---

## subscriptions

* id
* user_id
* plan_id
* status
* start_date
* end_date

---

# 9. Thiết kế WebSocket

## Xác thực

JWT Authentication.

---

## Room

Định dạng:

conversation:{conversationId}

Ví dụ:

conversation:100

---

## Client Events

* send_message
* seen_message
* typing_start
* typing_stop

---

## Server Events

* new_message
* message_seen
* user_online
* user_offline
* typing

---

# 10. Luồng Chat

Người dùng gửi tin nhắn

↓

WebSocket Gateway

↓

Lưu PostgreSQL

↓

Phát sự kiện new_message

↓

Người nhận nhận được ngay lập tức

---

# 11. Thiết kế AI

AI KHÔNG được tự động trả lời.

AI KHÔNG được tự động gửi tin nhắn.

AI chỉ hoạt động khi người dùng bấm nút AI.

---

## Sinh Bio

Đầu vào:

* Hồ sơ cá nhân
* Sở thích
* Mục tiêu quan hệ

Đầu ra:

* Bio hoàn chỉnh

---

## Gợi ý bắt chuyện

Đầu vào:

* Hồ sơ hai người

Đầu ra:

* Câu hỏi mở đầu phù hợp

---

## Gợi ý trả lời

Đầu vào:

* Tin nhắn gần nhất

Đầu ra:

* Gợi ý trả lời

---

## Phân tích tương thích

Đầu vào:

* Personality Test
* Sở thích
* Mục tiêu quan hệ

Đầu ra:

* Báo cáo tương thích

---

# 12. Hệ thống quản trị

## Dashboard

* Tổng người dùng
* Tổng match
* Tổng cuộc trò chuyện
* Tổng tin nhắn

---

## Quản lý người dùng

* Xem người dùng
* Khoá tài khoản
* Xác thực tài khoản

---

## Kiểm duyệt

* Xem báo cáo
* Xử lý báo cáo

---

# 13. Điều kiện hoàn thành MVP V1

Người dùng có thể:

1. Đăng ký tài khoản.
2. Đăng nhập.
3. Hoàn thiện hồ sơ.
4. Làm Personality Test.
5. Nhận danh sách match từ AI.
6. Match với người khác.
7. Chat realtime.
8. Gửi ảnh.
9. Gửi voice.
10. Xem trạng thái online.
11. Xem trạng thái đã đọc.
12. Sử dụng AI Assistant theo yêu cầu.

Nếu toàn bộ luồng trên hoạt động ổn định thì MVP V1 được xem là hoàn thành.
