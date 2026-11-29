import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/mahasiswa.dart';
import 'form_screen.dart';

class DetailScreen extends StatelessWidget {
  final Mahasiswa mahasiswa;

  const DetailScreen({super.key, required this.mahasiswa});

  @override
  Widget build(BuildContext context) {
    final initial =
        mahasiswa.nama.isEmpty ? '?' : mahasiswa.nama[0].toUpperCase();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Mahasiswa'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // pushReplacement supaya data lama tidak tampil lagi setelah edit
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => FormScreen(mahasiswa: mahasiswa),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header avatar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Text(
                      initial,
                      style: const TextStyle(
                        fontSize: 40,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    mahasiswa.nama,
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    mahasiswa.nim,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),

            // Informasi detail
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildInfoCard(context,
                      icon: Icons.school,
                      title: 'Jurusan',
                      value: mahasiswa.jurusan),
                  const SizedBox(height: 12),
                  _buildInfoCard(context,
                      icon: Icons.calendar_today,
                      title: 'Angkatan',
                      value: mahasiswa.angkatan),
                  const SizedBox(height: 12),
                  _buildInfoCard(context,
                      icon: Icons.email,
                      title: 'Email',
                      value: mahasiswa.email),
                  const SizedBox(height: 12),
                  _buildInfoCard(context,
                      icon: Icons.phone,
                      title: 'Nomor Telepon',
                      value: mahasiswa.telepon ?? 'Tidak ada'),
                  const SizedBox(height: 12),
                  _buildInfoCard(context,
                      icon: Icons.access_time,
                      title: 'Tanggal Terdaftar',
                      value: DateFormat('dd MMMM yyyy, HH:mm')
                          .format(mahasiswa.createdAt)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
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
