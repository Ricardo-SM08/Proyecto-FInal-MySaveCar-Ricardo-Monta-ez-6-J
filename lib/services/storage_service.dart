import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = const Uuid();

  Future<List<String>> uploadImages(List<File> images, String userId) async {
    List<String> downloadUrls = [];

    for (var image in images) {
      try {
        // Generamos un nombre único para cada foto
        String fileName = '${_uuid.v4()}.jpg';
        // Creamos la ruta en el Storage: publicaciones/ID_DEL_USUARIO/NOMBRE_ARCHIVO.jpg
        Reference ref = _storage.ref().child('publicaciones/$userId/$fileName');
        
        UploadTask uploadTask = ref.putFile(image);
        TaskSnapshot snapshot = await uploadTask;
        
        String url = await snapshot.ref.getDownloadURL();
        downloadUrls.add(url);
      } catch (e) {
        throw Exception('Error al subir imagen: $e');
      }
    }
    return downloadUrls;
  }
}