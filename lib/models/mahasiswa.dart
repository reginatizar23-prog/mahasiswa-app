import 'package:cloud_firestore/cloud_firestore.dart';

class Mahasiswa {
  String? id;
  String nim;
  String nama;
  String jurusan;
  String angkatan;
  String email;
  String? telepon;
  DateTime createdAt;

  Mahasiswa({
    this.id,
    required this.nim,
    required this.nama,
    required this.jurusan,
    required this.angkatan,
    required this.email,
    this.telepon,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Firestore Document -> Model
  factory Mahasiswa.fromFirestore(Map<String, dynamic> data, String id) {
    final created = data['createdAt'];
    return Mahasiswa(
      id: id,
      nim: (data['nim'] ?? '').toString(),
      nama: (data['nama'] ?? '').toString(),
      jurusan: (data['jurusan'] ?? '').toString(),
      angkatan: (data['angkatan'] ?? '').toString(),
      email: (data['email'] ?? '').toString(),
      telepon: data['telepon'] as String?,
      createdAt: created is Timestamp ? created.toDate() : DateTime.now(),
    );
  }

  // Model -> Firestore Document
  Map<String, dynamic> toFirestore() {
    return {
      'nim': nim,
      'nama': nama,
      'jurusan': jurusan,
      'angkatan': angkatan,
      'email': email,
      'telepon': telepon,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  Mahasiswa copyWith({
    String? id,
    String? nim,
    String? nama,
    String? jurusan,
    String? angkatan,
    String? email,
    String? telepon,
    DateTime? createdAt,
  }) {
    return Mahasiswa(
      id: id ?? this.id,
      nim: nim ?? this.nim,
      nama: nama ?? this.nama,
      jurusan: jurusan ?? this.jurusan,
      angkatan: angkatan ?? this.angkatan,
      email: email ?? this.email,
      telepon: telepon ?? this.telepon,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
