# 🃏 XÌ DÁCH PHỐ (Vietnamese Blackjack Offline + Facebook Rank)

Phiên bản game **Xì Dách Offline đấu AI Bot** hoàn chỉnh, tích hợp trọn bộ tính năng **Giữ Chân Người Chơi (Retention Engine)** đỉnh cao: **Vòng Quay Thần Tài**, **Nhiệm Vụ Hàng Ngày & Hòm Thần Tài**, **Điểm Danh 7 Ngày**, **Tủ Đồ Đổi Màu Bàn & Mặt Bài**, **Hệ Thống 10 Cấp Bậc Rank Danh Vọng**, **Đua Top Tuần Facebook** và **Cơ chế Quảng Cáo (Ads Rewarded) Siêu Hút CTR**, được thiết kế chuẩn 100% chính sách duyệt của **Meta Instant Games / Facebook Gaming**.

---

## 🚀 1. Cách Chạy Thử & Build Lên Facebook Instant Games
Không cần cài đặt `Node.js` hay thuê VPS ngoài (Dùng hosting miễn phí 100% của Facebook). 
- **Chơi thử Offline**: Nhấp đúp chuột trực tiếp vào file [`index.html`](file:///home/vinicorp/Bản%20tải%20về/xidachv2/index.html) hoặc chạy `python3 -m http.server 8080`.
- **Khóa chế độ dọc (`PORTRAIT`)**: Cấu hình chuẩn Meta trong [`fbapp-config.json`](file:///home/vinicorp/Bản%20tải%20về/xidachv2/fbapp-config.json) + màn hình nhắc xoay dọc tự động trên trình duyệt di động.
- **Tích hợp Facebook SDK v8.0 (`FBBridge`)**: Hỗ trợ sẵn Quảng cáo có thưởng (Rewarded Video), Quảng cáo xen kẽ (Interstitial), Lưu điểm Cloud (`player.setDataAsync`), Chia sẻ thẻ thách đấu Messenger (`shareAsync` / `context.chooseAsync`) và BXH đa người chơi (**Toàn Server FB**, **Bạn Bè FB**, **Đua Top Tuần**).
- **Build file `.zip` nộp Facebook**: Chạy `./build-fb.sh` để đóng gói `dist/xidach-pho-fb.zip`. Xem chi tiết tại [`DEPLOY_FACEBOOK.md`](file:///home/vinicorp/Bản%20tải%20về/xidachv2/DEPLOY_FACEBOOK.md).

---

## 🎡 2. Bộ Tính Năng Giữ Chân Game Thủ (Retention & Habit Loop)

Để người chơi không chỉ chơi 1 lần rồi xóa mà **mở game đều đặn mỗi ngày**:

### A. 🎡 Vòng Quay Thần Tài (Lucky Fortune Wheel)
* **Lượt Quay Miễn Phí Mỗi Ngày (Free Daily Spin)**: Mỗi ngày đăng nhập được quay 1 lần miễn phí.
* **Cơ Chế Xem Ads Quay Thêm**: Dùng hết lượt miễn phí? Hiện nút "Quay Thêm (Xem Ads 5s)" — kích thích xem quảng cáo tự nguyện liên tục!
* **8 Ô Phần Thưởng**:
  1. 🪙 100 Điểm Rank
  2. 🔮 1 Vé Bói Bài VIP
  3. 🪙 200 Điểm Rank
  4. 💥 1 Vé Cứu Quắc Thần Thánh
  5. 🪙 500 Điểm Rank
  6. 🛡️ 1 Bùa Bảo Vệ Chuỗi Thắng
  7. 🪙 50 Điểm Tiếp Tế
  8. 👑 **JACKPOT 1,000 ĐIỂM RANK!**
* Âm thanh ticking giòn giã mô phỏng cơ học thật + Pháo hoa nổ ăn mừng!

### B. 📋 Hệ Thống Nhiệm Vụ Hàng Ngày (Daily Quests)
Tạo mục tiêu cụ thể trong từng ván chơi:
1. 🎮 **Lên sới làm nóng**: Chơi đủ 3 ván bài -> Nhận 150 ⭐.
2. 🏆 **Khắc tinh nhà cái**: Thắng 1 ván bất kỳ -> Nhận 200 ⭐.
3. 🔮 **Bậc thầy thiên cơ**: Dùng Bói Bài hoặc Soi Bài 1 lần -> Nhận 150 ⭐ + 1 Vé Cứu Quắc.
4. 🔥 **Bản lĩnh thần bài**: Đạt chuỗi 3 trận thắng HOẶC Dằn Non thành công -> Nhận 300 ⭐ + 1 Vé Bói Bài.
* **Hòm Thần Tài Ngày (Daily Mega Chest)**: Hoàn thành cả 4 nhiệm vụ để mở khóa Hòm Quà Khủng nhận **+500 ⭐** và danh hiệu Chuyên Cần!

### C. 🎁 Điểm Danh 7 Ngày (7-Day Login Streak)
Tạo động lực đăng nhập 7 ngày liên tục:
* Ngày 1: 100 ⭐
* Ngày 2: 200 ⭐ + 1 Vé Bói Bài
* Ngày 3: 300 ⭐ + 1 Vé Cứu Quắc
* Ngày 4: 400 ⭐ + 1 Bùa Bảo Vệ Chuỗi
* Ngày 5: 600 ⭐ + Khung Avatar Bạc
* Ngày 6: 800 ⭐ + 2 Vé Bói Bài
* Ngày 7: 🎆 **HÒM ĐẠI THẦN BÀI: 1,500 ⭐ + Vé Rồng Vàng**

### D. 🎨 Tủ Đồ Cá Nhân (Skin Shop: Đổi Màu Bàn & Mặt Bài)
Cho phép game thủ cá nhân hóa sới bài theo sở thích và phong thủy:
* **Mặt Bàn Nỉ (Table Felts)**:
  - 🟦 **Navy Hoàng Gia** (Mặc định - Thanh lịch, tập trung)
  - 🟥 **Đỏ Nhung Casino** (Sòng bạc thượng lưu, may mắn phát tài)
  - 🟪 **Cyber Dạ Quang** (Phong cách tương lai ma mị)
  - 🟩 **Lục Bảo Thần Tài** (Ngọc bích Macau đại gia)
* **Hoa Văn Lưng Bộ Bài (Card Decks)**:
  - ⚜️ **Lam Cổ Điển** (Họa tiết hoàng gia truyền thống)
  - 🐉 **Rồng Vàng Mạ 24K** (Long phụng sum vầy mạ vàng)
  - ⚡ **Laser Cyber Matrix** (Viền neon xanh tím)
  - 🔥 **Hỏa Phượng Hoàng** (Lửa đỏ rực cháy)
* Đổi giao diện tức thì (Live preview) và tự động lưu vào máy!

---

## 🎭 3. Các "Thế Bài Hay" & Chiều Sâu Chiến Thuật

1. 🌟 **Xì Bàng (Đôi Át - AA)**: Thế bài tối thượng! Ăn **x3 điểm**.
2. ⚡ **Xì Dách (Át + 10/J/Q/K)**: Thắng lớn ăn **x2 điểm**.
3. 🎆 **Lục Linh Thần Thánh (6 lá $\le$ 21 điểm)**: Trúng Jackpot ăn **x5 điểm**!
4. 👑 **Ngũ Linh (5 lá $\le$ 21 điểm)**: Rút đủ 5 lá không quắc, ăn **x2.5 điểm**.
5. ✨ **Đồng Chất (Flush - 3 đến 5 lá cùng chất Cơ/Rô/Chuồn/Bích)**: Thưởng thêm **+50% điểm (+x1.5)**.
6. 🔥 **Tam Hoa Tụ Đỉnh (3 lá cùng số điểm, VD: 7-7-7)**: Ăn **x2 điểm**.
7. 🎭 **Thế "Dằn Non (Lừa Cái)" (Liều Ăn Nhiều)**:
   - Khi bài từ 12-15 điểm, bấm **"🎭 Dằn Non (Lừa Cái)"**.
   - Nếu Nhà Cái rút bài bị **Quắc (> 21đ)**: Bạn THẮNG ăn **x1.8 điểm**!
   - Nếu Nhà Cái đủ tuổi (15-21đ): Bạn THUA vì chưa đủ 16 tuổi!
8. 🔮 **Bùa "Bói Lá Kế Tiếp" (Scry Deck)**:
   - Soi trước lá bài trên đỉnh nọc bài: Biết trước rút vào có bị Quắc hay không!

---

## 🏆 4. Đua Top Facebook Được Gì? (Leaderboard & Flexing)

* 🥇 **TOP 1 (Đệ Nhất Thần Bài)**: Khung Avatar Rồng Vàng 24K 3D + Danh hiệu phát sáng `[Đệ Nhất Thần Bài]` + 5,000 RP + 10 Vé Bói Bài.
* 🥈 **TOP 2-3 (Á Quân)**: Khung Bạch Ngân Hoàng Gia + Danh hiệu `[Bậc Thầy Xì Dách]` + 2,500 RP + 5 Vé Bói Bài.
* 🥉 **TOP 4-10 (Tinh Anh)**: Khung Cyber Neon + 1,000 RP + 2 Vé Bói Bài.
* 🎖️ **TOP 11-50**: Huy hiệu Chiến Thần + 500 RP Tiếp Tế.
* 📢 **Chứng Chỉ Thần Bài (Flex Card)**: Tạo thẻ khoe chiến tích 3D mạ vàng kèm chuỗi thắng và lời thách đấu để dán lên Story Facebook / gửi Messenger 1 chạm!

---

## 👑 5. Hệ Thống 10 Cấp Bậc Danh Vọng (Chuẩn eSports)

1. 🪵 **Tập Sự**: 0 – 199 Điểm | Mở Bác Ba Tạp Hóa & Mức 10đ
2. 🥉 **Tân Thủ**: 200 – 499 Điểm | Mở mức 20đ & Tiếp tế +5%
3. 🛡️ **Đồng Đoàn**: 500 – 999 Điểm | Mở Tuấn "Gáy Sớm" & Mức 50đ (+10% Win Bonus)
4. 🥈 **Bạc Tinh Anh**: 1,000 – 1,799 Điểm | Mở Cô Bảy Vịt Lộn & Bùa Bói Bài (+15% Win Bonus)
5. 🥇 **Vàng Phú Quý**: 1,800 – 2,799 Điểm | Mở Đại Gia Phố Huyện & Mức 200đ (+20% Win Bonus)
6. 💎 **Bạch Kim Uy Quyền**: 2,800 – 4,199 Điểm | Mở **Chủ Tịch Giấu Nghề** (+25% Win Bonus)
7. 👑 **Kim Cương Bất Bại**: 4,200 – 5,999 Điểm | Mở mức 500đ & Hiệu ứng Tinh Thể (+30% Win Bonus)
8. 🔮 **Cao Thủ Dằn Mặt**: 6,000 – 8,499 Điểm | Mở **Thiên Tôn Thần Bài** (+35% Win Bonus)
9. ⚔️ **Đại Cao Thủ**: 8,500 – 11,999 Điểm | Mở mức 1,000đ & Hào quang Lửa Đỏ VIP (+40% Win Bonus)
10. ⚡ **Thần Bài Đại Thánh**: 12,000+ Điểm | Vương Miện Hoàng Gia 3D, x1.5 Điểm Thưởng & Top 1 Facebook
