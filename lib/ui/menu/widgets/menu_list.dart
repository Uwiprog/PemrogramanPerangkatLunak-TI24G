import 'package:flutter/material.dart';
import '../../../domain/models/menu_item.dart';
import '../../core/window_size.dart';

class MenuList extends StatelessWidget {
  final List<MenuItem> items;
  final ValueChanged<MenuItem> onTap;
  final ValueChanged<MenuItem> onAdd;
  final Map<MenuItem, int> orderItems;

  const MenuList({
    super.key,
    required this.items,
    required this.onTap,
    required this.onAdd,
    required this.orderItems,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final qty = orderItems[item] ?? 0;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => onTap(item),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 24,
                    child: Icon(
                      item.kategori == 'Minuman'
                          ? Icons.local_cafe
                          : item.kategori == 'Snack'
                              ? Icons.fastfood
                              : Icons.restaurant,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.nama,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.kategori,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              formatRupiah(item.harga),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            if (qty > 0)
                              Text(
                                '($qty di pesanan)',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    onPressed: () => onAdd(item),
                    icon: const Icon(Icons.add),
                    tooltip: 'Tambah ${item.nama}',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}