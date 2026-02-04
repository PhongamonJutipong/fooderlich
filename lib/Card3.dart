import 'package:flutter/material.dart';

class Card3 extends StatelessWidget {
  const Card3({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 350,
        height: 450,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: const DecorationImage(
            image: AssetImage('assets/Images/cafe.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.black.withOpacity(0.6),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.bookmark_border, color: Colors.white),
                  const SizedBox(height: 8),
                  Text(
                    'Recipe Trends',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    alignment: WrapAlignment.start,
                    spacing: 12,
                    runSpacing: 12,
                    children: const [
                      _RecipeChip(label: 'Healthy'),
                      _RecipeChip(label: 'Vegan'),
                      _RecipeChip(label: 'Carrots'),
                      _RecipeChip(label: 'Greens'),
                      _RecipeChip(label: 'Wheat'),
                      _RecipeChip(label: 'Pescetarian'),
                      _RecipeChip(label: 'Mint'),
                      _RecipeChip(label: 'Lemongrass'),
                      _RecipeChip(label: 'Salad'),
                      _RecipeChip(label: 'Water'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecipeChip extends StatelessWidget {
  final String label;

  const _RecipeChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: Colors.grey[800],
      labelStyle: const TextStyle(color: Colors.white, fontSize: 12),
    );
  }
}
