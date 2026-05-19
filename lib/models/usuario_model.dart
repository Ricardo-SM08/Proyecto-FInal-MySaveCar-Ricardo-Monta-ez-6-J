class UsuarioModel {
  final String id;
  final String email;
  final String? telefono;
  final String rol; // 'comprador', 'vendedor', 'admin'
  final bool activo;
  final bool verificado;
  
  // Datos exclusivos de vendedor (Pueden ser null si es solo comprador)
  final String? tipoVendedor; // 'particular', 'agencia'
  final String? nombreNegocio;
  final String? rfc;

  UsuarioModel({
    required this.id,
    required this.email,
    this.telefono,
    this.rol = 'comprador',
    this.activo = true,
    this.verificado = false,
    this.tipoVendedor,
    this.nombreNegocio,
    this.rfc,
  });

  // Factory para convertir el documento de Firestore a nuestro Objeto Dart
  factory UsuarioModel.fromJson(Map<String, dynamic> json, String documentId) {
    return UsuarioModel(
      id: documentId,
      email: json['email'] ?? '',
      telefono: json['telefono'],
      rol: json['rol'] ?? 'comprador',
      activo: json['activo'] ?? true,
      verificado: json['verificado'] ?? false,
      tipoVendedor: json['tipoVendedor'],
      nombreNegocio: json['nombreNegocio'],
      rfc: json['rfc'],
    );
  }

  // Método para convertir nuestro Objeto Dart a un Map para guardar en Firestore
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'telefono': telefono,
      'rol': rol,
      'activo': activo,
      'verificado': verificado,
      'tipoVendedor': tipoVendedor,
      'nombreNegocio': nombreNegocio,
      'rfc': rfc,
      'actualizado_en': DateTime.now().toIso8601String(),
    };
  }
}