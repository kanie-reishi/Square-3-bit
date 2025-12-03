3-bit Square Circuit on Quartus (A² for A = A₂A₁A₀)
📌 Giới thiệu

Dự án này hiện thực mạch bình phương số 3 bit (Square 3-bit)
	​
Mạch được thiết kế và mô phỏng bằng Intel Quartus Prime, gồm hai phiên bản:

Phiên bản 1 (Original Design)

Dùng phương pháp “partial product” giống multiplier:

3 cổng AND

2 Half Adder (HA)

1 Full Adder (FA)

1 cổng Buffer (dùng để đưa A₀ → S₀)

Phiên bản 2 (Optimized Boolean Design)

Sau khi phân tích K-map và rút gọn biểu thức Boolean, mạch được tối ưu thành:

4 cổng AND

1 cổng OR

1 cổng XOR

2 cổng NOT

1 cổng Buffer

Phiên bản này ít phần tử hơn, dễ đọc và chạy nhanh hơn.

Cả hai thiết kế đều được kiểm chứng bằng mô phỏng waveform trong Quartus.

📐 Mô tả hoạt động

Đầu vào:

A2, A1, A0 — số 3-bit cần bình phương.

Đầu ra:

S5..S0 — kết quả 6-bit của A².

Biểu thức Boolean rút gọn

S0 = A0
S1 = 0
S2 = A1 & ~A0
S3 = A0 & (A1 ^ A2)
S4 = A2 & (~A1 | A0)
S5 = A2 & A1

Phiên bản tối ưu được xây dựng trực tiếp từ các biểu thức này.

🧩 Thiết kế 1: Sơ đồ multiplier thu gọn

Phiên bản đầu tiên dựa trên cách nhân A × A:

3 cổng AND tạo partial product

2 Half Adder để cộng các bit cùng trọng số

1 Full Adder để xử lý carry

1 Buffer để đưa A₀ trực tiếp ra S₀

Phiên bản này hoạt động đúng nhưng có số lượng cổng nhiều hơn cần thiết.

⚡ Thiết kế 2: Mạch tối ưu (K-map Simplified)

Sau khi tối giản bằng K-map:

Số lượng cổng giảm đáng kể

Chỉ còn 4 AND, 1 OR, 1 XOR, 2 NOT và 1 buffer

Mạch nhỏ gọn, dễ route và dễ mô phỏng

Đây là phiên bản chính thức của dự án.

🧪 Mô phỏng và kiểm chứng

Dự án có kèm:

File testbench (nếu có)

Waveform .vwf mô phỏng toàn bộ 8 giá trị từ 000 → 111

Kết quả mô phỏng trùng khớp bảng chân trị của A²

| A2 A1 A0 | A² (decimal) | S5..S0 |
| -------- | ------------ | ------ |
| 1 1 0    | 6² = 36      | 100100 |
| 1 1 1    | 7² = 49      | 110001 |

📷 Hình ảnh & Screenshot

![Schematic Square 3 bit](./images/Schematic%20square%203%20bit.png)
![Schematic Square 3 bit k map](./images/Schematic%20square%203%20bit%20k%20map.png)
![Waveform](./images/Waveform.png)

🚀 Kết luận

Dự án trình bày quy trình thiết kế mạch số hoàn chỉnh:

Từ mô hình multiplier

Đến tối giản bằng Boolean / K-map

Và kiểm chứng bằng waveform mô phỏng
