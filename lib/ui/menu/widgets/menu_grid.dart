import 'package:flutter/material.dart';
import '../../../domain/models/menu_item.dart';
import '../../core/window_size.dart';

class MenuGrid extends StatelessWidget {
  final List<MenuItem> items;
  final MenuItem? selectedItem;
  final ValueChanged<MenuItem> onSelect;
  final ValueChanged<MenuItem> onAdd;

  const MenuGrid({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onSelect,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 260,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 190,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = selectedItem?.id == item.id;

        return Card(
          color: isSelected ? colorScheme.primaryContainer : null,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => onSelect(item),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        item.kategori == 'Minuman'
                            ? Icons.local_cafe
                            : item.kategori == 'Snack'
                                ? Icons.fastfood
                                : Icons.restaurant,
                        color: isSelected
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.primary,
                      ),
                      IconButton.filledTonal(
                        onPressed: () => onAdd(item),
                        icon: const Icon(Icons.add, size: 18),
                        visualDensity: VisualDensity.compact,
                        tooltip: 'Tambah ${item.nama}',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.nama,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.kategori,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatRupiah(item.harga),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.primary,
                        ),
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