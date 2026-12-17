import 'package:flutter/material.dart';
import '../../domain/models/menu_item.dart';
import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

class MenuScreen extends StatelessWidget {
  final MenuViewModel viewModel;

  const MenuScreen({super.key, required this.viewModel});

  void _openDetailModal(BuildContext context, MenuItem item) {
    viewModel.selectMenu(item);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            final qty = viewModel.orderItems[item] ?? 0;
            return ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.85,
              ),
              child: MenuDetail(
                item: item,
                quantity: qty,
                onAdd: () => viewModel.addOrder(item),
                onRemove: () => viewModel.decrementOrder(item),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final sizeClass = getWindowSizeClass(context);
    final isWide = sizeClass != WindowSizeClass.compact;

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final menus = viewModel.filteredMenus;
        final selected = viewModel.selectedMenu ??
            (menus.isNotEmpty ? menus.first : null);

        final categoryChips = Material(
          color: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: viewModel.categories.map((category) {
                final isSelected = viewModel.selectedCategory == category;
                return ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (_) => viewModel.selectCategory(category),
                );
              }).toList(),
            ),
          ),
        );

        if (!isWide) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              categoryChips,
              Expanded(
                child: MenuList(
                  items: menus,
                  orderItems: viewModel.orderItems,
                  onTap: (item) => _openDetailModal(context, item),
                  onAdd: (item) => viewModel.addOrder(item),
                ),
              ),
            ],
          );
        }

        // Tablet / Wide Layout (medium & expanded)
        final detailFlex = sizeClass == WindowSizeClass.expanded ? 4 : 5;
        final gridFlex = sizeClass == WindowSizeClass.expanded ? 6 : 5;

        return Row(
          children: [
            Expanded(
              flex: gridFlex,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  categoryChips,
                  Expanded(
                    child: MenuGrid(
                      items: menus,
                      selectedItem: selected,
                      onSelect: (item) => viewModel.selectMenu(item),
                      onAdd: (item) => viewModel.addOrder(item),
                    ),
                  ),
                ],
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(
              flex: detailFlex,
              child: selected == null
                  ? const Center(child: Text('Pilih menu untuk melihat detail'))
                  : MenuDetail(
                      item: selected,
                      quantity: viewModel.orderItems[selected] ?? 0,
                      onAdd: () => viewModel.addOrder(selected),
                      onRemove: () => viewModel.decrementOrder(selected),
                    ),
            ),
          ],
        );
      },
    );
  }
}