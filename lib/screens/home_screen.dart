import 'package:flutter/material.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Data statis (dummy) untuk todo list yang tersimpan secara lokal dan simple
  final List<Map<String, dynamic>> _todos = [
    {'title': 'Belajar Navigasi Flutter', 'isDone': true},
    {'title': 'Membuat UI Search Screen', 'isDone': true},
    {'title': 'Menambahkan halaman Todo List', 'isDone': false},
    {'title': 'Mengisi waktu luang ngoding', 'isDone': false},
  ];

  @override
  Widget build(BuildContext context) {
    // Karena dipanggil di main_screen lewat BottomNavigationBar,
    // Scaffold di sini otomatis akan menempati body dari main_screen
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daftar Tugas Anda',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Catatan apa yang harus Anda kerjakan hari ini?',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          
          // Daftar Todo
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                final todo = _todos[index];
                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    leading: Checkbox(
                      value: todo['isDone'],
                      activeColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _todos[index]['isDone'] = value;
                        });
                      },
                    ),
                    title: Text(
                      todo['title'],
                      style: TextStyle(
                        fontSize: 16,
                        decoration: todo['isDone']
                            ? TextDecoration.lineThrough
                            : null,
                        color: todo['isDone']
                            ? Colors.black38
                            : Colors.black87,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      // Kita letakkan tombol navigasi detailnya di Floating Action Button
      // karena ini juga fitur material design Flutter yang menarik.
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blueAccent,
        onPressed: () {
          // Navigator.push kembali ke konsep awal
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const DetailScreen(),
            ),
          );
        },
        icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white),
        label: const Text(
          'Detail Halaman',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}