import 'package:flutter/material.dart';
import 'ui/core/window_size.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/pesanan/pesanan_screen.dart';

void main() {
  runApp(const NusaKantinApp());
}

class NusaKantinApp extends StatelessWidget {
  const NusaKantinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const NusaKantinShell(),
    );
  }
}

class NusaKantinShell extends StatefulWidget {
  const NusaKantinShell({super.key});

  @override
  State<NusaKantinShell> createState() => _NusaKantinShellState();
}

class _NusaKantinShellState extends State<NusaKantinShell> {
  final MenuViewModel _viewModel = MenuViewModel();
  int _selectedIndex = 0;

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizeClass = getWindowSizeClass(context);
    final useRail = sizeClass != WindowSizeClass.compact;

    final body = SafeArea(
      child: IndexedStack(
        index: _selectedIndex,
        children: [
          MenuScreen(viewModel: _viewModel),
          PesananScreen(viewModel: _viewModel),
        ],
      ),
    );

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final count = _viewModel.totalItemCount;

        return Scaffold(
          appBar: AppBar(
            title: Text(_selectedIndex == 0 ? 'NusaKantin - Menu' : 'NusaKantin - Pesanan'),
          ),
          body: useRail
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: (index) {
                        setState(() => _selectedIndex = index);
                      },
                      labelType: NavigationRailLabelType.all,
                      destinations: [
                        const NavigationRailDestination(
                          icon: Icon(Icons.restaurant_menu_outlined),
                          selectedIcon: Icon(Icons.restaurant_menu),
                          label: Text('Menu'),
                        ),
                        NavigationRailDestination(
                          icon: Badge(
                            isLabelVisible: count > 0,
                            label: Text('$count'),
                            child: const Icon(Icons.shopping_bag_outlined),
                          ),
                          selectedIcon: Badge(
                            isLabelVisible: count > 0,
                            label: Text('$count'),
                            child: const Icon(Icons.shopping_bag),
                          ),
                          label: const Text('Pesanan'),
                        ),
                      ],
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: body),
                  ],
                )
              : body,
          bottomNavigationBar: useRail
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() => _selectedIndex = index);
                  },
                  destinations: [
                    const NavigationDestination(
                      icon: Icon(Icons.restaurant_menu_outlined),
                      selectedIcon: Icon(Icons.restaurant_menu),
                      label: 'Menu',
                    ),
                    NavigationDestination(
                      icon: Badge(
                        isLabelVisible: count > 0,
                        label: Text('$count'),
                        child: const Icon(Icons.shopping_bag_outlined),
                      ),
                      selectedIcon: Badge(
                        isLabelVisible: count > 0,
                        label: Text('$count'),
                        child: const Icon(Icons.shopping_bag),
                      ),
                      label: 'Pesanan',
                    ),
                  ],
                ),
        );
      },
    );
  }
}