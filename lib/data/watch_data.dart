import 'package:flutter/material.dart';
import '../models/watch_model.dart';

final List<WatchModel> watchesData = [
  WatchModel(
    id: 1,
    name: 'Apple Watch SE Gen 2',
    brand: 'Apple',
    price: 349.99,
    imageAsset: 'assets/images/watch1.png',
    colors: ['Silver', 'Bright Orange', 'Starlight'],
    cardColor: const Color(0xFFFFE5DC),
  ),
  WatchModel(
    id: 2,
    name: 'Galaxy Watch 4',
    brand: 'Samsung',
    price: 249.99,
    imageAsset: 'assets/images/watch2.png',
    colors: ['Rose Gold', 'Black'],
    cardColor: const Color(0xFFFFF0F5),
  ),
  WatchModel(
    id: 3,
    name: 'Amazfit GTS 2',
    brand: 'Amazfit',
    price: 199.99,
    imageAsset: 'assets/images/watch3.png',
    colors: ['Blue', 'Black'],
    cardColor: const Color(0xFFE3F2FD),
  ),
  WatchModel(
    id: 4,
    name: 'Galaxy Watch 7',
    brand: 'Samsung',
    price: 279.99,
    imageAsset: 'assets/images/watch4.png', 
    colors: ['Yellow', 'Gray'],
    cardColor: const Color(0xFFFFF9C4),
  ),
];