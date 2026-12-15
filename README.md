<p align="center"><img src="icons/icon-192.png" width="96" alt=""></p>

# Filament dry check · Kiểm tra sấy nhựa

Does your 3D printing filament need drying? Enter the material, diameter, room humidity, temperature and time exposed, and get a verdict. **[Open the web app](https://hhieu203-collab.github.io/filament-dry-check/)** or get the Mac app from [Releases](https://github.com/hhieu203-collab/filament-dry-check/releases/latest).

Languages: English (default), Tiếng Việt, 简体中文, 日本語, 한국어, Español, Français, Deutsch. Pick one at the top of the page; your choice is remembered. Corrections to the translations are welcome: they all live in `LANGS` in `index.html`.

---

Công cụ nhỏ cho người in 3D FDM: nhập loại nhựa, đường kính sợi, độ ẩm và nhiệt độ phòng, thời gian cuộn nhựa đã để ngoài, và xem ngay cuộn nhựa **còn dùng tốt**, **sắp tới ngưỡng** hay **nên sấy trước khi in**.

Hỗ trợ: ABS / ASA, PLA, PETG, TPU 95A, PC, Nylon PA6/66 · sợi 1.75 mm và 2.85 mm.

## Dùng ngay

- **Trên web (mọi máy, cả điện thoại):** https://hhieu203-collab.github.io/filament-dry-check/
  Trên iPhone/Android có thể chọn "Thêm vào màn hình chính" để dùng như một app.
- **App cho Mac:** tải file `.zip` mới nhất ở mục [Releases](https://github.com/hhieu203-collab/filament-dry-check/releases/latest), giải nén và kéo `Kiểm tra sấy nhựa.app` vào thư mục Applications.
  App chưa được ký bằng tài khoản Apple Developer, nên lần đầu mở: **chuột phải vào app → Mở → Mở**. Nếu macOS vẫn chặn, vào *Cài đặt hệ thống → Quyền riêng tư & Bảo mật* và bấm *Vẫn mở*. Cần macOS 13 trở lên, chạy được trên cả Apple Silicon và Intel.

## Cách tính

1. Độ ẩm bão hoà của nhựa chỉ phụ thuộc độ ẩm phòng. Nếu phòng khô hơn mức "an toàn dưới" của loại nhựa đó, sợi không bao giờ chạm ngưỡng.
2. Hơi nước khuếch tán từ mặt ngoài vào tâm sợi (khuếch tán Fick theo bán kính, sợi trần, ban đầu khô).
3. Nóng hơn thì khuếch tán nhanh hơn (Arrhenius, Ea = 40 kJ/mol, gốc 22 °C).
4. **Mức sử dụng = thời gian để ngoài ÷ thời gian tới ngưỡng.** Dưới 0.25: tốt · 0.25–1: sát ngưỡng · trên 1: nên sấy.

| Nhựa | Khuếch tán (mm²/h, 22 °C) | Hút ẩm @50% RH | Ngưỡng in | An toàn dưới |
|---|--:|--:|--:|--:|
| ABS / ASA | 0.0042 | 0.06 % | 0.10 % | 73 % RH |
| PLA | 0.0071 | 0.37 % | 0.50 % | 68 % RH |
| PETG | 0.0034 | 0.35 % | 0.30 % | 43 % RH |
| TPU 95A | 0.0038 | 0.46 % | 0.30 % | 38 % RH |
| PC | 0.0047 | 0.28 % | 0.15 % | 27 % RH |
| Nylon PA6/66 | 0.0010 | 2.70 % | 0.50 % | 18 % RH |

Mô hình và thông số theo *FDM 3D Print Filament Moisture Exposure Tolerance Nomograph* của Fred Thomas (2026), dựa trên Aniskevich et al., Polymers 15, 2600 (2023); Preprints 202604.1293 (2026); Gong et al., SFF Symp. (2022).

Kết quả là **ước lượng**: cuộn quấn chặt hút ẩm chậm hơn sợi trần và mỗi hãng nhựa mỗi khác. Nhiệt độ sấy trong app là mức tham khảo thông dụng; hãy ưu tiên khuyến nghị của nhà sản xuất.

## Cấu trúc

- `index.html` – toàn bộ app (một file HTML, không cần cài gì).
- `manifest.webmanifest`, `icons/` – để thêm vào màn hình chính.
- `mac/main.swift` – vỏ app Mac (cửa sổ WebKit hiển thị `index.html`).
- `mac/Icon.swift` – vẽ icon app.
- `mac/build.sh` – build `Kiểm tra sấy nhựa.app` và file zip vào `dist/` (cần Xcode Command Line Tools): `./mac/build.sh 1.0.0`

## Giấy phép

Mã nguồn theo giấy phép MIT (xem `LICENSE`). Mô hình và thông số vật liệu thuộc về các tác giả được nêu ở trên.
