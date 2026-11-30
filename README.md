# 🃏 XÌ DÁCH PHỐ (Vietnamese Blackjack Offline + Facebook Rank)

Phiên bản game **Xì Dách Offline đấu AI Bot** kèm **Hệ Thống 6 Cấp Bậc Rank Facebook**, **Lộ Trình Mở Khóa Nhân Vật** và **Cơ chế Quảng Cáo (Ads Rewarded) Siêu Hút CTR**, được thiết kế chuẩn 100% chính sách duyệt của **Meta Instant Games / Facebook Gaming**.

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

## 🏆 2. Hệ Thống 6 Cấp Bậc & Lộ Trình Mở Khóa (Rank Progression)

Trò chơi xây dựng lộ trình cày cấp bậc đậm chất eSports/Casual Gaming:
1. 🥉 **Đồng (Tân Thủ)**: 0 - 299 Điểm
   * *Đặc quyền*: Mở khóa Bác Ba Tạp Hóa & Mức thách đấu 20đ.
2. 🥈 **Bạc (Thực Tập)**: 300 - 699 Điểm
   * *Đặc quyền*: Mở khóa Tuấn "Gáy Sớm" & Mức thách đấu 50đ.
3. 🏆 **Vàng (Chiến Thần)**: 700 - 1,299 Điểm
   * *Đặc quyền*: Mở khóa Cô Bảy Vịt Lộn & Mức thách đấu 100đ.
4. 💎 **Bạch Kim (Cao Thủ Phố)**: 1,300 - 2,199 Điểm
   * *Đặc quyền*: Mở khóa Đại Gia Phố Huyện & Mức thách đấu 200đ.
5. 👑 **Kim Cương (Bậc Thầy)**: 2,200 - 3,499 Điểm
   * *Đặc quyền*: Huy hiệu Kim Cương tỏa sáng & Thưởng điểm thắng +20%.
6. 🔥 **Thách Đấu (Huyền Thoại)**: 3,500+ Điểm
   * *Đặc quyền*: Vương miện Huyền Thoại & Đua Top 1 Bảng Vàng Facebook.

* **Thanh Tiến Trình Trực Quan**: Hiển thị tỷ lệ % điểm tiến tới cấp bậc tiếp theo ngay dưới Header.
* **Màn Hình Thăng Hạng**: Khi vượt ngưỡng điểm, hiệu ứng pháo hoa + kèn vinh danh + popup chúc mừng thăng hạng xuất hiện.
* **Khóa Đối Thủ & Mức Cược**: Đối thủ cấp cao sẽ bị khóa và chỉ mở khi bạn đạt đủ rank yêu cầu, kích thích động lực cày game liên tục.

---

## 🎯 3. Các Tính Năng Đột Phá Khác

### 🌟 A. Luật Xì Dách Chuẩn Dân Gian Việt Nam
1. **Xét 2 lá đầu tiên:**
   - **Xì Bàng (A - A)**: Thắng lớn ngay lập tức, thưởng x2.5 điểm thách đấu.
   - **Xì Dách (A + 10/J/Q/K)**: Thắng lớn, thưởng x1.5 điểm thách đấu.
2. **Tính điểm lá Át (A) linh hoạt:** Tự động tính 1, 10 hoặc 11 sao cho điểm số tối ưu $\le 21$ không bị Quắc.
3. **Quy định Đủ Tuổi & Dằn:**
   - Người chơi phải đạt tối thiểu **16 điểm** mới được Dằn.
   - Nhà cái phải đạt tối thiểu **15 điểm** mới được dừng bốc.
4. **Ngũ Linh (5 lá $\le$ 21 điểm):** Ăn x2 điểm, thắng mọi bài thường.
5. **Quắc bài (> 21 điểm):** Quá 21 điểm bị xử thua (hoặc bấm Cứu Quắc).

---

### 💰 B. Cơ Chế Rewarded Ads Đánh Trúng Tâm Lý
1. **💥 CỨU QUẮC (Undo Bust Card)**: Xem video 5s để hủy lá bài quắc vừa rút, trở về số điểm an toàn trước đó.
2. **👁️ SOI LÁ BÀI ÚP CỦA BOT**: Bật hiệu ứng X-Ray hé lộ lá úp của Bot để quyết định rút hay dằn.
3. **🛡️ BẢO VỆ CHUỖI THẮNG (Streak Shield)**: Bảo toàn chuỗi thắng 🔥 khi chẳng may thua ván bài.
4. **🎁 TIẾP TẾ ĐIỂM RANK**: Nhận 200 điểm miễn phí từ "UBND Phường" khi cạn điểm.

---

### 🎨 C. Đồ Họa 3D & Âm Thanh Web Audio
- Bàn Gỗ Sồi Hoàng Gia viền đồng, mặt nỉ xanh Navy rọi đèn Spotlight.
- Bộ bài Casino với họa tiết Hoàng Gia (🤴 K, 👑 Q, ⚔️ J, Phù hiệu Át khổng lồ).
- Nút bấm 3D thụt nhún chân thực khi chạm.
- 100% âm thanh Web Audio API độc lập, không lỗi file ngoài.
