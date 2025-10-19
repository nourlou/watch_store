import 'package:flutter/material.dart';
import '../models/watch_model.dart';

class DetailsScreen extends StatelessWidget {
  final WatchModel watch;

  const DetailsScreen({super.key, required this.watch});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: watch.imageAsset.isNotEmpty
                    ? Image.asset(
                        watch.imageAsset,
                        height: 300,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const CircularProgressIndicator();
                        },
                      )
                    : const CircularProgressIndicator(),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          watch.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B153D),
                          ),
                        ),
                        Text(
                          '(With solo loop)',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                
                ],
              ),
              const SizedBox(height: 20),

              const Text(
                'Colors',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B153D),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: watch.colors.map((color) {
                  bool isSelected = color == 'Bright Orange'; 
                  return GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 80,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _getColorFromName(color),
                        border: isSelected
                            ? Border.all(color: const Color(0xFF5B41FF), width: 2)
                            : Border.all(color: Colors.grey[300]!, width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          color,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              const Text(
                'Details',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B153D),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'The aluminum case is lightweight and made from 100 percent recycled aerospace grade alloy.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5B41FF),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_cart, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        'Add to Cart | \$${watch.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'silver':
        return Colors.grey[200]!;
      case 'bright orange':
        return const Color(0xFFFF5722);
      case 'starlight':
        return const Color(0xFFF5F5F5);
      case 'rose gold':
        return const Color.fromARGB(255, 239, 203, 219);
      case 'black':
        return Colors.black;
      case 'blue':
        return const Color.fromARGB(255, 146, 166, 183);
      case 'yellow':
        return Colors.yellow;
      case 'gray':
        return const Color.fromARGB(255, 159, 180, 244);
      default:
        return Colors.black;
    }
  }
}