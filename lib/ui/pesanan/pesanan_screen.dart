import 'package:flutter/material.dart';
import '../core/window_size.dart';
import '../menu/menu_view_model.dart';

class PesananScreen extends StatelessWidget {
  final MenuViewModel viewModel;

  const PesananScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final entries = viewModel.orderItems.entries.toList();

        if (entries.isEmpty) {
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 64,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Belum ada pesanan',
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Silakan pilih menu favoritmu dari tab Menu.',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        final isLandscape =
            MediaQuery.orientationOf(context) == Orientation.landscape;

        final listSection = ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: entries.length,
          itemBuilder: (context, index) {
            final item = entries[index].key;
            final qty = entries[index].value;
            final subtotal = item.harga * qty;

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(12),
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
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          '${formatRupiah(item.harga)} x $qty = ${formatRupiah(subtotal)}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton.outlined(
                              onPressed: () => viewModel.decrementOrder(item),
                              icon: const Icon(Icons.remove),
                              visualDensity: VisualDensity.compact,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                '$qty',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            IconButton.outlined(
                              onPressed: () => viewModel.addOrder(item),
                              icon: const Icon(Icons.add),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );

        final summarySection = Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: isLandscape
                ? const BorderRadius.only(topLeft: Radius.circular(16))
                : const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Text(
                      'Total (${viewModel.totalItemCount} item)',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      formatRupiah(viewModel.totalPrice),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () {
                        viewModel.clearOrders();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Pesanan berhasil dibuat!'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Pesan Sekarang'),
                    ),
                    OutlinedButton.icon(
                      onPressed: viewModel.clearOrders,
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Kosongkan'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );

        if (isLandscape) {
          return Row(
            children: [
              Expanded(flex: 3, child: listSection),
              Expanded(flex: 2, child: Align(
                alignment: Alignment.bottomCenter,
                child: summarySection,
              )),
            ],
          );
        }

        return Column(
          children: [
            Expanded(child: listSection),
            summarySection,
          ],
        );
      },
    );
  }
}