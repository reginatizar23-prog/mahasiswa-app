import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/mahasiswa.dart';

class MahasiswaService extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'mahasiswa';

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Get semua mahasiswa (realtime)
  Stream<List<Mahasiswa>> getMahasiswaStream() {
    return _firestore
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Mahasiswa.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  // Get mahasiswa by ID
  Future<Mahasiswa?> getMahasiswaById(String id) async {
    try {
      final doc = await _firestore.collection(_collection).doc(id).get();
      final data = doc.data();
      if (doc.exists && data != null) {
        return Mahasiswa.fromFirestore(data, doc.id);
      }
      return null;
    } catch (e) {
      _errorMessage = 'Error: $e';
      notifyListeners();
      return null;
    }
  }

  // Tambah mahasiswa
  Future<bool> addMahasiswa(Mahasiswa mahasiswa) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final nimCheck = await _firestore
          .collection(_collection)
          .where('nim', isEqualTo: mahasiswa.nim)
          .get();

      if (nimCheck.docs.isNotEmpty) {
        _errorMessage = 'NIM sudah terdaftar!';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      await _firestore.collection(_collection).add(mahasiswa.toFirestore());

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error menambah data: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update mahasiswa
  Future<bool> updateMahasiswa(String id, Mahasiswa mahasiswa) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final nimCheck = await _firestore
          .collection(_collection)
          .where('nim', isEqualTo: mahasiswa.nim)
          .get();

      if (nimCheck.docs.any((d) => d.id != id)) {
        _errorMessage = 'NIM sudah digunakan mahasiswa lain!';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      await _firestore
          .collection(_collection)
          .doc(id)
          .update(mahasiswa.toFirestore());

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error update data: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Hapus mahasiswa
  Future<bool> deleteMahasiswa(String id) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _firestore.collection(_collection).doc(id).delete();

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error hapus data: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Cari mahasiswa (NIM, nama, jurusan)
  Future<List<Mahasiswa>> searchMahasiswa(String query) async {
    try {
      final q = query.toLowerCase();
      final snapshot = await _firestore.collection(_collection).get();

      return snapshot.docs
          .map((doc) => Mahasiswa.fromFirestore(doc.data(), doc.id))
          .where((m) =>
              m.nim.toLowerCase().contains(q) ||
              m.nama.toLowerCase().contains(q) ||
              m.jurusan.toLowerCase().contains(q))
          .toList();
    } catch (e) {
      _errorMessage = 'Error pencarian: $e';
      notifyListeners();
      return [];
    }
  }
}
