import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/usuario_model.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Crear o actualizar el perfil del usuario
  Future<void> saveUser(UsuarioModel usuario) async {
    try {
      await _db.collection('usuarios').doc(usuario.id).set(
            usuario.toJson(),
            SetOptions(merge: true), // Merge evita borrar info existente si solo actualizamos
          );
    } catch (e) {
      throw Exception('Error al guardar el usuario en Firestore: $e');
    }
  }

  // Obtener el perfil del usuario
  Future<UsuarioModel?> getUser(String uid) async {
    try {
      DocumentSnapshot doc = await _db.collection('usuarios').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        return UsuarioModel.fromJson(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      throw Exception('Error al obtener el usuario: $e');
    }
  }
  Future<void> createPublicacion(PublicacionModel publicacion) async {
    try {
      await _db.collection('publicaciones').doc(publicacion.id).set(publicacion.toJson());
    } catch (e) {
      throw Exception('Error al crear la publicación: $e');
    }
  }
}