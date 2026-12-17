# flutter_application_10 

A new Flutter project for campus assignment 10: Nusa Kantin

# NusaKantin

Aplikasi katalog menu kantin kampus dan pemesanan berbasis Flutter dengan penerapan desain responsif untuk ukuran layar compact (< 600), medium (600–839), dan expanded (>= 840).

## Fitur Utama
- **Menu Screen**:
  - Filter kategori menggunakan `Wrap` dan `ChoiceChip`.
  - Pada ukuran HP (`compact`), menampilkan daftar menu dengan `ListView.builder` dan membuka detail menu melalui modal bottom sheet.
  - Pada ukuran tablet / layar lebar (`medium` & `expanded`), menampilkan grid menu dengan `SliverGridDelegateWithMaxCrossAxisExtent` berdampingan dengan panel detail menu (`LayoutBuilder`).
- **Pesanan Screen**:
  - Menampilkan daftar item yang dipesan, pengaturan jumlah item, dan total harga pesanan.
  - Menyesuaikan tata letak saat orientasi portrait maupun landscape serta aman dari text scale hingga 200% dan area `SafeArea`.

## Screenshot Halaman

### Ukuran HP (Portrait & Landscape)
| Menu (Portrait) | Pesanan (Portrait) | Menu / Pesanan (Landscape) |
| --- | --- | --- |
| ![Menu HP Portrait]<img width="550" height="1069" alt="Screenshot 2026-12-17 113104" src="https://github.com/user-attachments/assets/3ee36687-c8ea-408f-9f21-8ad3128f0d49" />
 | ![Pesanan HP Portrait]<img width="1920" height="1200" alt="Screenshot 2026-12-17 123953" src="https://github.com/user-attachments/assets/c561c76f-8aa4-45d1-87ef-acea3ce6d47a" />
 | ![HP Landscape]<img width="745" height="998" alt="Screenshot 2026-12-17 113221" src="https://github.com/user-attachments/assets/2ecf0389-6bc9-465c-aea9-7d781b0f0ae7" />
 |

### Ukuran Tablet / Layar Lebar
| Menu Grid + Detail (Tablet) | Pesanan (Tablet) |
| --- | --- |
| ![Menu Tablet](screenshots/tablet-menu.png) | ![Pesanan Tablet](screenshots/tablet-pesanan.png) |

## Pengujian Layout (Widget Test)
Pengujian responsivitas layout berada di `test/widget/responsive_layout_test.dart` menggunakan `tester.view.physicalSize` untuk menguji:
1. **HP Portrait (`390x844`) + Text Scale 200%**: Menggunakan `NavigationBar` dan `MenuList` tanpa overflow.
2. **HP Landscape (`844x390`)**: Menambah pesanan dan membuka halaman `PesananScreen` tanpa error/overflow.
3. **Tablet (`1024x768`)**: Menggunakan `NavigationRail`, `MenuGrid`, dan `MenuDetail` berdampingan tanpa error/overflow.

Jalankan pengujian dengan perintah:
```bash
flutter test

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
