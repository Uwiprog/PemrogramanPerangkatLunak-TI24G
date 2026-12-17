import '../../domain/models/menu_item.dart';

class MenuRepository {
  const MenuRepository();

  List<MenuItem> getMenus() {
    return const [
      MenuItem(
        id: 'm1',
        nama: 'Nasi Goreng Kampus',
        kategori: 'Makanan Berat',
        harga: 15000,
        deskripsi: 'Nasi goreng spesial dengan telur ceplok, ayam suwir, kerupuk, dan acar segar.',
      ),
      MenuItem(
        id: 'm2',
        nama: 'Mie Ayam Bakso',
        kategori: 'Makanan Berat',
        harga: 14000,
        deskripsi: 'Mie kenyal dengan topping ayam kecap manis gurih, 2 bakso sapi, dan pangsit.',
      ),
      MenuItem(
        id: 'm3',
        nama: 'Ayam Geprek Sambal Bawang',
        kategori: 'Makanan Berat',
        harga: 16000,
        deskripsi: 'Ayam crispy digeprek dengan sambal bawang pedas nampol dan nasi hangat.',
      ),
      MenuItem(
        id: 'm4',
        nama: 'Tahu Gejrot',
        kategori: 'Snack',
        harga: 8000,
        deskripsi: 'Tahu pong goreng disiram kuah asam manis pedas dengan ulekan bawang dan cabai.',
      ),
      MenuItem(
        id: 'm5',
        nama: 'Pisang Coklat Keju',
        kategori: 'Snack',
        harga: 10000,
        deskripsi: 'Pisang goreng crispy dengan limpahan susu kental manis, coklat meses, dan keju parut.',
      ),
      MenuItem(
        id: 'm6',
        nama: 'Es Teh Manis',
        kategori: 'Minuman',
        harga: 5000,
        deskripsi: 'Teh melati segar dengan gula asli dan es batu melimpah.',
      ),
      MenuItem(
        id: 'm7',
        nama: 'Es Jeruk Peras',
        kategori: 'Minuman',
        harga: 7000,
        deskripsi: 'Perasan jeruk asli tanpa pemanis buatan, cocok buat siang bolong di kampus.',
      ),
      MenuItem(
        id: 'm8',
        nama: 'Kopi Susu Gula Aren',
        kategori: 'Minuman',
        harga: 12000,
        deskripsi: 'Espresso mantap dipadukan susu segar dan gula aren asli.',
      ),
    ];
  }
}