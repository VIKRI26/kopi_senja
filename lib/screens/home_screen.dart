import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_colors.dart';
import '../data/dummy_data.dart';
import '../providers/menu_provider.dart';
import '../widgets/menu_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MenuProvider>();
    final items = vm.items;

    return Scaffold(
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            _Header(favoriteCount: vm.favoriteCount),
            const SizedBox(height: 16),
            // Filter kategori
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final c = categories[i];
                  final selected = c == vm.category;
                  return ChoiceChip(
                    label: Text(c),
                    selected: selected,
                    selectedColor: AppColors.green,
                    labelStyle: TextStyle(color: selected ? Colors.white : AppColors.dark),
                    onSelected: (_) => vm.setCategory(c),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: items.isEmpty
                  ? const Center(child: Text('Menu tidak ditemukan'))
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: items.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 14,
                        crossAxisSpacing: 14,
                        childAspectRatio: 0.78,
                      ),
                      itemBuilder: (_, i) => MenuCard(
                        item: items[i],
                        isFavorite: vm.isFavorite(items[i].id),
                        onFavorite: () => vm.toggleFavorite(items[i].id),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final int favoriteCount;
  const _Header({required this.favoriteCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 190,
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 56, 20, 0),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.dark, AppColors.coffee, AppColors.green],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Selamat datang di',
                          style: TextStyle(color: Colors.white70, fontSize: 14)),
                      SizedBox(height: 4),
                      Text('Kopi Senja ☕',
                          style: TextStyle(
                              color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Seduh hangat, nikmati senja',
                          style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.favorite, color: Colors.white, size: 16),
                      const SizedBox(width: 4),
                      Text('$favoriteCount', style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Kolom pencarian menumpuk di bawah banner
          Positioned(
            left: 16,
            right: 16,
            bottom: -24,
            child: Material(
              elevation: 4,
              borderRadius: BorderRadius.circular(14),
              child: TextField(
                onChanged: context.read<MenuProvider>().setQuery,
                decoration: InputDecoration(
                  hintText: 'Cari menu favoritmu...',
                  prefixIcon: const Icon(Icons.search, color: AppColors.coffee),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
