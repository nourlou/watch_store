import 'package:flutter/material.dart';
import 'package:watch_store/models/watch_model.dart';
import '../data/watch_data.dart';
import '../widgets/category_chip.dart';
import '../widgets/watch_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'Smart Watch';
  final List<String> categories = ['Smart Watch', 'Apple', 'Samsung', 'Xiaomi', 'Huawei'];
  final TextEditingController _searchController = TextEditingController();
  List<WatchModel> filteredWatches = watchesData;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterWatches);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterWatches() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredWatches = watchesData.where((watch) {
        final categoryMatch = selectedCategory == 'Smart Watch' || watch.brand == selectedCategory;
        final searchMatch = watch.name.toLowerCase().contains(query) || watch.brand.toLowerCase().contains(query);
        return categoryMatch && searchMatch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Find your suitable\nwatch now.',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                    color: Color(0xFF1B153D),
                  ),
                ),
                const SizedBox(height: 24),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search watches...',
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 14,
                      ),
                      prefixIcon: const Icon(Icons.search, color: Color(0xFF737785)),
                      suffixIcon: const Icon(Icons.qr_code_scanner, color: Color(0xFF737785)),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected = category == selectedCategory;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: CategoryChip(
                          label: category,
                          isSelected: isSelected,
                          onTap: () {
                            setState(() => selectedCategory = category);
                            _filterWatches();
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: filteredWatches.length,
                  itemBuilder: (context, index) {
                    return WatchCard(watch: filteredWatches[index]);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}