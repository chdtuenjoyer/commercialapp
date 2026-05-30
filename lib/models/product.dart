import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.description,
    required this.imagePath,
    this.sizes = const [38, 40, 42, 44],
    this.reviews = const [],
  });

  final int id;
  final String name;
  final double price;
  final String category;
  final String description;
  final String imagePath;
  final List<int> sizes;
  final List<String> reviews;
}

class AssetFallbackImage extends StatelessWidget {
  const AssetFallbackImage(
    this.primary, {
    super.key,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
  });

  final String primary;
  final double? height;
  final double? width;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final alt = primary.endsWith('.jpg')
        ? primary.replaceAll(RegExp(r"\.jpg$"), '.png')
        : primary.replaceAll(RegExp(r"\.png$"), '.jpg');

    return Image.asset(
      primary,
      height: height,
      width: width,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          alt,
          height: height,
          width: width,
          fit: fit,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: height,
              width: width,
              color: Colors.grey.shade200,
              child: const Icon(Icons.broken_image, color: Colors.grey),
            );
          },
        );
      },
    );
  }
}

final List<Product> products = [
  const Product(
    id: 1,
    name: 'Aurora Headphones',
    price: 89.99,
    category: 'Audio',
    description:
        'Immersive sound, soft cushions, and app control for your daily playlist.',
    imagePath: 'assets/images/aurora_headphones.jpg',
    reviews: [
      'Great sound quality and comfortable fit.',
      'Perfect for long listening sessions.',
    ],
  ),
  const Product(
    id: 2,
    name: 'Nova Sneakers',
    price: 54.50,
    category: 'Shoes',
    description:
        'Lightweight sneakers with breathable design for busy city days.',
    imagePath: 'assets/images/nova_sneakers.jpg',
    reviews: [
      'Extremely comfortable and stylish.',
      'Ideal for walking and casual wear.',
    ],
  ),
  const Product(
    id: 3,
    name: 'Luna Smartwatch',
    price: 129.00,
    category: 'Wearables',
    description:
        'Track steps, sleep, and notifications with a vibrant touchscreen.',
    imagePath: 'assets/images/luna_smartwatch.jpg',
    reviews: [
      'The display is crisp and easy to read.',
      'Excellent battery life and fitness tracking.',
    ],
  ),
  const Product(
    id: 4,
    name: 'Studio Backpack',
    price: 42.75,
    category: 'Accessories',
    description:
        'A roomy and stylish backpack for work, travel, and everyday use.',
    imagePath: 'assets/images/studio_backpack.jpg',
    reviews: [
      'Lots of pockets and feels durable.',
      'Great value for the price.',
    ],
  ),
];