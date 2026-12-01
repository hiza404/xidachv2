# 🚀 Hướng Dẫn Build & Đưa Game "Xì Dách Phố" Lên Facebook Instant Games

Tài liệu này hướng dẫn từng bước để bạn **build gói `.zip` chuẩn Meta**, bật **Quảng Cáo kiếm tiền (Audience Network)**, bật **Bảng Xếp Hạng nhiều người chơi trên Facebook** và khóa **Chế độ màn hình dọc (Portrait)** trên mọi điện thoại.

---

## Bước 1: Tạo Ứng Dụng Instant Games Trên Meta Developers

1. Truy cập [developers.facebook.com](https://developers.facebook.com) và đăng nhập.
2. Bấm **My Apps (Ứng dụng của tôi)** $\rightarrow$ **Create App (Tạo ứng dụng)**.
3. Chọn trường hợp sử dụng: **Other / Khác** $\rightarrow$ Chọn loại ứng dụng **Gaming** (hoặc **Instant Games**).
4. Đặt tên game (Ví dụ: **Xì Dách Phố**) và tạo App.
5. Trong menu bên trái của App Dashboard, thêm sản phẩm **Instant Games** (nếu chưa có sẵn).

---

## Bước 2: Tạo Bảng Xếp Hạng Nhiều Người Chơi Trên Facebook

Để tab **🌍 Toàn Server FB** và **👥 Bạn Bè FB** lưu điểm thật của hàng nghìn người chơi trên Facebook:

1. Vào menu **Instant Games** $\rightarrow$ chọn **Leaderboards (Bảng xếp hạng)**.
2. Bấm **Add Leaderboard** để tạo **2 bảng xếp hạng** đúng tên như sau:
   - **Bảng 1 (BXH Tổng Toàn Server)**:
     - **Name (Tên)**: `xidach_global_rank` *(giữ chính xác từng ký tự)*
     - **Score Format**: `Numeric` (`Integer`)
     - **Sort Order**: `Higher is better`
     - **Leaderboard Reset**: `None` (vĩnh viễn)
   - **Bảng 2 (BXH Đua Top Tuần)**:
     - **Name (Tên)**: `xidach_weekly_rank`
     - **Score Format**: `Numeric` (`Integer`)
     - **Sort Order**: `Higher is better`
     - **Leaderboard Reset**: `Weekly` (tự động reset hàng tuần để người chơi đua top)

*(Nếu bạn muốn đổi tên Leaderboard khác, chỉ cần sửa `LEADERBOARD_GLOBAL` và `LEADERBOARD_WEEKLY` trong biến `FB_CONFIG` ở đầu thẻ `<script>` trong `index.html`).*

---

## Bước 3: Bật Quảng Cáo Kiếm Tiền (Meta Audience Network)

1. Vào **Monetization Manager** trong tài khoản Meta Business / App Dashboard.
2. Tạo Property & Placements cho Instant Games:
   - **Rewarded Video Placement** (Quảng cáo có thưởng — dùng cho *Cứu Quắc, Soi Lá Úp, Bói Bài, Bảo Vệ Chuỗi, Tiếp Tế, Quay Thêm*).
   - **Interstitial Placement** (Quảng cáo xen kẽ giữa các ván — mặc định hiện mỗi 5 ván một lần).
3. Copy 2 mã **Placement ID** vừa tạo, mở [`index.html`](file:///home/vinicorp/Bản%20tải%20về/xidachv2/index.html) tìm cụm `FB_CONFIG` và dán vào:
   ```js
   const FB_CONFIG = {
     REWARDED_AD_ID: 'DAN_MA_REWARDED_PLACEMENT_ID_CUA_BAN_VAO_DAY',
     INTERSTITIAL_AD_ID: 'DAN_MA_INTERSTITIAL_PLACEMENT_ID_CUA_BAN_VAO_DAY',
     LEADERBOARD_GLOBAL: 'xidach_global_rank',
     LEADERBOARD_WEEKLY: 'xidach_weekly_rank',
     INTERSTITIAL_EVERY_N_ROUNDS: 5
   };
   ```
*(Lưu ý: Khi chưa dán Placement ID thật hoặc đang test offline trên máy tính, game sẽ tự động dùng trình mô phỏng quảng cáo 5 giây để bạn test luồng chơi không bị gián đoạn!)*

---

## Bước 4: Đóng Gói Bản Build Chuẩn Facebook (`build-fb.sh`)

Cấu trúc file ZIP nộp lên Facebook bắt buộc phải đặt `index.html` và [`fbapp-config.json`](file:///home/vinicorp/Bản%20tải%20về/xidachv2/fbapp-config.json) (khóa `"orientation": "PORTRAIT"`) ở **thư mục gốc của file `.zip`**.

Chỉ cần chạy 1 lệnh trong thư mục dự án:
```bash
./build-fb.sh
```
Lệnh sẽ tự động kiểm tra hợp lệ JSON/HTML/JS và xuất ra file sẵn sàng upload tại:
```
dist/xidach-pho-fb.zip
```

---

## Bước 5: Upload Lên Hosting Miễn Phí Của Facebook & Chơi Thử

1. Vào App Dashboard $\rightarrow$ **Instant Games** $\rightarrow$ **Web Hosting**.
2. Bấm **Upload Version** $\rightarrow$ chọn file `dist/xidach-pho-fb.zip`.
3. Chờ vài giây xử lý xong, bấm dấu `★` (**Push to Production**) hoặc bấm link **Test on Messenger / Facebook** để chơi thử ngay trên điện thoại!
4. Khi bấm **Play** trên Messenger hoặc App Facebook trên điện thoại:
   - Màn hình tự động khóa **chế độ dọc (`PORTRAIT`)**.
   - Tự động lấy tên & ảnh đại diện Facebook thật của bạn.
   - Điểm Rank, Chuỗi Thắng, Túi Đồ và Màu Bàn tự động lưu lên Cloud Facebook (`FBInstant.player.setDataAsync`).
   - Điểm số tự động đẩy lên BXH **Toàn Server FB** & **Bạn Bè FB** theo thời gian thực.

---

## Bước 6: Lưu Ý Khi Gửi Xét Duyệt (App Review)
- Chuẩn bị Icon game `512x512` và ảnh bìa Banner `1200x630` trong phần **Details** của Instant Games.
- Chọn danh mục: **Card / Strategy** (đã tuân thủ chính sách Meta: không dùng bàn nỉ xanh sòng bạc, không nạp rút đổi thưởng tiền thật, dùng *Điểm Thách Đấu* và *Xếp Hạng*).
- Thêm tài khoản Facebook Tester trong mục **Roles -> Testers** để bạn bè bấm vào chơi thử trước khi bấm **Submit for Review**.
