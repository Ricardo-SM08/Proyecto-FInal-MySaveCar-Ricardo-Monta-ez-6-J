class PublicacionModel {
  final String id;
  final String vendedorId;
  final String tipo; // 'auto', 'insumo', 'refaccion'
  final String titulo;
  final String descripcion;
  final double precio;
  final String estado; // 'activa', 'pausada', 'vendida'
  final List<String> imagenes; // URLs de Firebase Storage
  
  // Datos embebidos
  final Map<String, dynamic>? vehiculoInfo; // {marca, modelo, anio, kilometraje}
  final Map<String, dynamic>? productoInfo; // {marca, numero_parte, es_oem}

  PublicacionModel({
    required this.id,
    required this.vendedorId,
    required this.tipo,
    required this.titulo,
    required this.descripcion,
    required this.precio,
    this.estado = 'activa',
    this.imagenes = const [],
    this.vehiculoInfo,
    this.productoInfo,
  });

  factory PublicacionModel.fromJson(Map<String, dynamic> json, String documentId) {
    return PublicacionModel(
      id: documentId,
      vendedorId: json['vendedor_id'] ?? '',
      tipo: json['tipo'] ?? 'auto',
      titulo: json['titulo'] ?? '',
      descripcion: json['descripcion'] ?? '',
      precio: (json['precio'] ?? 0).toDouble(),
      estado: json['estado'] ?? 'activa',
      imagenes: List<String>.from(json['imagenes'] ?? []),
      vehiculoInfo: json['vehiculo_info'],
      productoInfo: json['producto_info'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vendedor_id': vendedorId,
      'tipo': tipo,
      'titulo': titulo,
      'descripcion': descripcion,
      'precio': precio,
      'estado': estado,
      'imagenes': imagenes,
      'vehiculo_info': vehiculoInfo,
      'producto_info': productoInfo,
      'actualizado_en': DateTime.now().toIso8601String(),
    };
  }
}