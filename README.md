# 🃏 XÌ DÁCH PHỐ (Vietnamese Blackjack Offline + Facebook Rank)

Phiên bản game **Xì Dách Offline đấu AI Bot** kèm **Hệ Thống 10 Cấp Bậc Rank Danh Vọng**, **Cơ Chế Đua Top Tuần & Phần Thưởng Facebook**, **Các Thế Bài Chiến Thuật Chiều Sâu** và **Cơ chế Quảng Cáo (Ads Rewarded) Siêu Hút CTR**, được thiết kế chuẩn 100% chính sách duyệt của **Meta Instant Games / Facebook Gaming**.

---

## 🚀 1. Cách Mở & Chơi Ngay
Không cần cài đặt `Node.js` hay dựng web server phức tạp. 
- **Cách 1**: Nhấp đúp chuột trực tiếp vào file [`index.html`](file:///home/vinicorp/Bản%20tải%20về/xidachv2/index.html) để mở bằng bất kỳ trình duyệt nào (Chrome, Edge, Safari, Firefox).
- **Cách 2**: Chạy server cục bộ nếu muốn kiểm tra trên mạng LAN / Điện thoại:
  ```bash
  python3 -m http.server 8080
  # Mở http://localhost:8080 trên trình duyệt
  ```

---

## 🎭 2. Các "Thế Bài Hay" & Chiều Sâu Chiến Thuật Mới

Không chỉ dừng lại ở rút và dằn đơn điệu, game sở hữu các thế bài kịch tính đậm chất dân gian Việt Nam:

1. 🌟 **Xì Bàng (Đôi Át - AA)**: Thế bài tối thượng! Thắng ngay lập tức ăn **x3 điểm**.
2. ⚡ **Xì Dách (Át + 10/J/Q/K)**: Thắng lớn ăn **x2 điểm**.
3. 🎆 **Lục Linh Thần Thánh (6 lá $\le$ 21 điểm)**: Thế bài siêu hiếm, trúng Jackpot ăn **x5 điểm**!
4. 👑 **Ngũ Linh (5 lá $\le$ 21 điểm)**: Rút đủ 5 lá không quắc, ăn **x2.5 điểm** (ưu tiên hơn mọi bài thường, nếu cả hai cùng Ngũ Linh thì ai ít điểm hơn sẽ thắng).
5. ✨ **Đồng Chất (Flush - 3 đến 5 lá cùng chất Cơ/Rô/Chuồn/Bích)**: Thưởng thêm **+50% điểm (+x1.5)**.
6. 🔥 **Tam Hoa Tụ Đỉnh (3 lá cùng số điểm, VD: 7-7-7)**: Thắng lớn ăn **x2 điểm**.
7. 🎭 **Thế "Dằn Non (Lừa Cái)" (Liều Ăn Nhiều)**:
   - Khi bài người chơi từ 12-15 điểm, nút Dằn chuyển thành **"🎭 Dằn Non (Lừa Cái)"**.
   - Nếu Nhà Cái rút bài bị **Quắc (> 21đ)**: Bạn THẮNG giòn giã ăn **x1.8 điểm** ("Lừa Cái Thành Công!")
   - Nếu Nhà Cái đủ tuổi (15-21đ): Bạn THUA vì chưa đủ 16 tuổi!
8. 🔮 **Bùa "Bói Lá Kế Tiếp" (Scry Deck)**:
   - Xem video ngắn để soi trước lá bài trên đỉnh nọc bài: Biết trước rút vào có bị Quắc hay không để đưa ra quyết định chuẩn xác!

---

## 🏆 3. Đua Top Facebook Được Gì? (Leaderboard & Season Rewards)

Bảng xếp hạng 2 Tab chuẩn Facebook Instant Games:

### Tab 1: 👥 BXH Bạn Bè Facebook
- Cạnh tranh trực tiếp thứ hạng với bạn bè Facebook.
- Nút **📢 Khoe Rank & Gáy Lên Facebook**: Tự động sinh ra **Chứng Chỉ Thần Bài (Flex Card)** 3D mạ vàng lộng lẫy (kèm Avatar, Rank, Điểm số, Chuỗi thắng cao nhất và Lời thách đấu) để sao chép đăng Story/Messenger 1 chạm!

### Tab 2: 🎁 Đua Top Tuần & Phần Thưởng Mùa Giải
- Đồng hồ đếm ngược mùa giải (Reset tối Chủ Nhật hàng tuần).
- Cơ cấu giải thưởng đỉnh cao:
  - 🥇 **TOP 1 (Đệ Nhất Thần Bài)**: Khung Avatar Rồng Vàng 24K 3D + Danh hiệu phát sáng `[Đệ Nhất Thần Bài]` + 5,000 Điểm Rank + 10 Vé Bói Bài VIP.
  - 🥈 **TOP 2-3 (Á Quân)**: Khung Bạch Ngân Hoàng Gia + Danh hiệu `[Bậc Thầy Xì Dách]` + 2,500 Điểm + 5 Vé Bói Bài.
  - 🥉 **TOP 4-10 (Tinh Anh)**: Khung Cyber Neon + Danh hiệu `[Cao Thủ Đua Top]` + 1,000 Điểm + 2 Vé Bói Bài.
  - 🎖️ **TOP 11-50 (Chiến Thần Tích Cực)**: Huy hiệu Vinh Danh + 500 Điểm tiếp tế.

---

## 👑 4. Hệ Thống 10 Cấp Bậc Danh Vọng Mới

Lộ trình thăng tiến 10 bậc chuẩn eSports:

1. 🪵 **Tập Sự (Giai Đoạn 1)**: 0 - 199 Điểm | Mở Bác Ba Tạp Hóa & Mức 10đ
2. 🥉 **Tân Thủ (Giai Đoạn 2)**: 200 - 499 Điểm | Mở Mức 20đ & Tiếp Tế +5%
3. 🛡️ **Đồng Đoàn (Chiến Binh)**: 500 - 999 Điểm | Mở Tuấn "Gáy Sớm" & Mức 50đ (+10% Win Bonus)
4. 🥈 **Bạc Tinh Anh**: 1,000 - 1,799 Điểm | Mở Cô Bảy Vịt Lộn, Mức 100đ & Bùa Bói Bài (+15% Win Bonus)
5. 🥇 **Vàng Phú Quý**: 1,800 - 2,799 Điểm | Mở Đại Gia Phố Huyện & Mức 200đ (+20% Win Bonus)
6. 💎 **Bạch Kim Uy Quyền**: 2,800 - 4,199 Điểm | Mở Chủ Tịch Giấu Nghề & Khung Viền Bạch Kim (+25% Win Bonus)
7. 👑 **Kim Cương Bất Bại**: 4,200 - 5,999 Điểm | Mở Mức 500đ & Hiệu ứng Kim Cương tỏa sáng (+30% Win Bonus)
8. 🔮 **Cao Thủ Dằn Mặt**: 6,000 - 8,499 Điểm | Mở Thiên Tôn Thần Bài & Thế Dằn Non Thưởng (+35% Win Bonus)
9. ⚔️ **Đại Cao Thủ**: 8,500 - 11,999 Điểm | Mở Mức 1,000đ & Hào quang Lửa Đỏ VIP (+40% Win Bonus)
10. ⚡ **Thần Bài Đại Thánh**: 12,000+ Điểm | Vương Miện Hoàng Gia 3D, x1.5 Điểm Thưởng & Top 1 Facebook

---

## 👥 5. Dàn Đối Thủ AI Bot Cá Tính (6 Nhân Vật)

1. 👴 **Bác Ba Tạp Hóa**: Lối đánh ăn chắc mặc bền, 16đ là dằn.
2. 😎 **Tuấn "Gáy Sớm"**: Máu liều, 17-18đ vẫn rút bài, thích cà khịa.
3. 👵 **Cô Bảy Vịt Lộn**: Hệ tâm linh, rút bài theo linh tính ngày chẵn/lẻ.
4. 🎩 **Đại Gia Phố Huyện**: Tiền nhiều, chơi bài theo xác suất toán học.
5. 🕶️ **Chủ Tịch Giấu Nghề**: Tinh quái, chuyên gia đọc vị và bắt bài dằn non.
6. ⚡ **Thiên Tôn Thần Bài**: Cao thủ ẩn danh, tuyệt kỹ đếm bài và ngũ linh vô song.

---

## 💰 6. Cơ Chế Rewarded Ads Đánh Trúng Tâm Lý
1. **💥 CỨU QUẮC (Undo Bust Card)**: Xem video 5s để hủy lá bài quắc vừa rút, trở về số điểm an toàn.
2. **👁️ SOI LÁ BÀI ÚP CỦA BOT**: Hé lộ 1 lá úp của Bot để tính toán nước đi.
3. **🔮 BÓI LÁ KẾ TIẾP**: Xem trước lá bài trên đỉnh nọc bài xem rút có bị quắc hay không.
4. **🛡️ BẢO VỆ CHUỖI THẮNG (Streak Shield)**: Bảo toàn chuỗi thắng 🔥 khi chẳng may thua ván bài.
5. **🎁 TIẾP TẾ ĐIỂM RANK**: Nhận điểm miễn phí khi cạn điểm thách đấu.
