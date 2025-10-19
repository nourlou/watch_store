import 'package:flutter/material.dart';

class WatchModel {
  final int id;
  final String name;
  final String brand;
  final double price;
  final String imageAsset;
  final List<String> colors;
  final Color cardColor;

  WatchModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageAsset,
    required this.colors,
    required this.cardColor,
  });
}
