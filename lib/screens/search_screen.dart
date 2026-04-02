import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Kolom Pencarian
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari sesuatu di sini...',
                hintStyle: const TextStyle(color: Colors.black38),
                prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Pencarian Populer',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          // Kata Kunci Populer Menggunakan Wrap & Chip
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildSearchChip('Flutter UI'),
              _buildSearchChip('Named Routes'),
              _buildSearchChip('State Management'),
              _buildSearchChip('Dart'),
            ],
          ),
          const Spacer(),
          // Ilustrasi Tengah (Ikon)
          Center(
            child: Column(
              children: [
                Icon(
                  Icons.content_paste_search_rounded,
                  size: 80,
                  color: Colors.blue.withOpacity(0.2),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Temukan materi belajar Anda!',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black45,
                  ),
                ),
                const SizedBox(height: 48), // memberi jarak dari bawah
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchChip(String label) {
    return ActionChip(
      onPressed: () {},
      label: Text(label),
      backgroundColor: Colors.blueAccent.withOpacity(0.1),
      labelStyle: const TextStyle(
        color: Colors.blueAccent,
        fontWeight: FontWeight.w600,
      ),
      side: BorderSide.none, // menghilangkan garis pinggir
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}