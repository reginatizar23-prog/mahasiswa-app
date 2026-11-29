import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:email_validator/email_validator.dart';
import '../models/mahasiswa.dart';
import '../services/mahasiswa_service.dart';

class FormScreen extends StatefulWidget {
  final Mahasiswa? mahasiswa;

  const FormScreen({super.key, this.mahasiswa});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nimController = TextEditingController();
  final _namaController = TextEditingController();
  final _jurusanController = TextEditingController();
  final _angkatanController = TextEditingController();
  final _emailController = TextEditingController();
  final _teleponController = TextEditingController();

  bool _isEdit = false;

  final List<String> _jurusanList = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Teknik Komputer',
    'Teknik Elektro',
    'Teknik Mesin',
    'Teknik Sipil',
    'Manajemen',
    'Akuntansi',
  ];

  @override
  void initState() {
    super.initState();
    final m = widget.mahasiswa;
    if (m != null) {
      _isEdit = true;
      _nimController.text = m.nim;
      _namaController.text = m.nama;
      _jurusanController.text = m.jurusan;
      _angkatanController.text = m.angkatan;
      _emailController.text = m.email;
      _teleponController.text = m.telepon ?? '';
      // Pastikan jurusan lama tetap ada di dropdown
      if (m.jurusan.isNotEmpty && !_jurusanList.contains(m.jurusan)) {
        _jurusanList.add(m.jurusan);
      }
    }
  }

  @override
  void dispose() {
    _nimController.dispose();
    _namaController.dispose();
    _jurusanController.dispose();
    _angkatanController.dispose();
    _emailController.dispose();
    _teleponController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final service = context.read<MahasiswaService>();

    final mahasiswa = Mahasiswa(
      id: widget.mahasiswa?.id,
      nim: _nimController.text.trim(),
      nama: _namaController.text.trim(),
      jurusan: _jurusanController.text.trim(),
      angkatan: _angkatanController.text.trim(),
      email: _emailController.text.trim(),
      telepon: _teleponController.text.trim().isEmpty
          ? null
          : _teleponController.text.trim(),
      createdAt: widget.mahasiswa?.createdAt,
    );

    final bool success;
    if (_isEdit) {
      success = await service.updateMahasiswa(widget.mahasiswa!.id!, mahasiswa);
    } else {
      success = await service.addMahasiswa(mahasiswa);
    }

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              _isEdit ? 'Data berhasil diupdate' : 'Data berhasil ditambahkan'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(service.errorMessage ?? 'Terjadi kesalahan'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Mahasiswa' : 'Tambah Mahasiswa'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // NIM
              TextFormField(
                controller: _nimController,
                decoration: const InputDecoration(
                  labelText: 'NIM *',
                  prefixIcon: Icon(Icons.badge),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'NIM harus diisi';
                  }
                  if (value.trim().length < 5) {
                    return 'NIM minimal 5 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Nama
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Lengkap *',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.words,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama harus diisi';
                  }
                  if (value.trim().length < 3) {
                    return 'Nama minimal 3 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Jurusan
              DropdownButtonFormField<String>(
                value: _jurusanController.text.isEmpty
                    ? null
                    : _jurusanController.text,
                decoration: const InputDecoration(
                  labelText: 'Jurusan *',
                  prefixIcon: Icon(Icons.school),
                  border: OutlineInputBorder(),
                ),
                items: _jurusanList
                    .map((j) => DropdownMenuItem(value: j, child: Text(j)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _jurusanController.text = value);
                  }
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Jurusan harus dipilih';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Angkatan
              TextFormField(
                controller: _angkatanController,
                decoration: const InputDecoration(
                  labelText: 'Angkatan *',
                  prefixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                  hintText: 'contoh: 2023',
                ),
                keyboardType: TextInputType.number,
                maxLength: 4,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Angkatan harus diisi';
                  }
                  final year = int.tryParse(value.trim());
                  if (year == null ||
                      year < 1950 ||
                      year > DateTime.now().year + 1) {
                    return 'Angkatan tidak valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Email
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email *',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Email harus diisi';
                  }
                  if (!EmailValidator.validate(value.trim())) {
                    return 'Format email tidak valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Telepon (opsional)
              TextFormField(
                controller: _teleponController,
                decoration: const InputDecoration(
                  labelText: 'Nomor Telepon (Opsional)',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                  hintText: 'contoh: 081234567890',
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value != null && value.trim().isNotEmpty) {
                    if (value.trim().length < 10) {
                      return 'Nomor telepon minimal 10 digit';
                    }
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Tombol simpan
              Consumer<MahasiswaService>(
                builder: (context, service, child) {
                  return ElevatedButton(
                    onPressed: service.isLoading ? null : _submitForm,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: service.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            _isEdit ? 'Update Data' : 'Simpan Data',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
