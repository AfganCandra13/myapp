import 'package:flutter/material.dart';
import '../widgets/task_list_item.dart';

class Task {
  final String title;
  final String description;
  bool isDone;

  Task({required this.title, required this.description, this.isDone = false});
}

// Kriteria 1: Tampilan Dashboard setelah login
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Data dummy untuk list (Kriteria 3: Terdapat sebuah List)
  List<Task> _tasks = [
    Task(title: 'Belajar Flutter', description: 'Selesaikan modul state management.', isDone: true),
    Task(title: 'Kerjakan Tugas Individu', description: 'Pastikan semua kriteria terpenuhi.', isDone: false),
    Task(title: 'Rapat Proyek', description: 'Siapkan presentasi untuk rapat jam 10 pagi.', isDone: false),
  ];

  // Fungsi untuk mengubah status tugas
  void _toggleTaskStatus(int index) {
    setState(() {
      _tasks[index].isDone = !_tasks[index].isDone;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard To-Do List'),
        automaticallyImplyLeading: false, // Menghilangkan tombol back dari Login
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              // Contoh navigasi kembali ke login (simulasi logout)
              Navigator.pop(context); 
            },
          )
        ],
      ),
      // Kriteria 3: Menggunakan ListView.builder untuk menampilkan list
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return TaskListItem(
            title: task.title,
            subtitle: task.description,
            isDone: task.isDone,
            // Aksi ketika item di-tap, memanggil fungsi untuk mengubah status
            onTap: () => _toggleTaskStatus(index), 
          );
        },
      ),
      // Kriteria 5: Menambah FloatingActionButton untuk menambah kompleksitas
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implementasi form tambah tugas
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Fitur Tambah Tugas belum diimplementasikan.')),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}