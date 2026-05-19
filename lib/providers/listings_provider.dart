import 'dart:io';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/publicacion_model.dart';
import '../services/database_service.dart';
import '../services/storage_service.dart';

class ListingsProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  final StorageService _storageService = StorageService();
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> createListing({
    required String vendedorId,
    required String tipo,
    required String titulo,
    required String descripcion,
    required double precio,
    required List<File> imagenes,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      // 1. Subir imágenes a Storage
      List<String> imageUrls = await _storageService.uploadImages(imagenes, vendedorId);

      // 2. Crear el modelo
      final newListing = PublicacionModel(
        id: const Uuid().v4(), // Generamos ID único para el documento
        vendedorId: vendedorId,
        tipo: tipo,
        titulo: titulo,
        descripcion: descripcion,
        precio: precio,
        imagenes: imageUrls,
      );

      // 3. Guardar en Firestore
      await _dbService.createPublicacion(newListing);

    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }

    _isLoading = false;
    notifyListeners();
  }
}