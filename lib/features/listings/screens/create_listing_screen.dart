import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/listings_provider.dart';

class CreateListingScreen extends StatefulWidget {
  const CreateListingScreen({super.key});

  @override
  State<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends State<CreateListingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _precioController = TextEditingController();
  
  String _tipoSeleccionado = 'auto'; // 'auto', 'insumo', 'refaccion'
  final List<File> _imagenesSeleccionadas = [];
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        _imagenesSeleccionadas.addAll(images.map((xFile) => File(xFile.path)));
      });
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      if (_imagenesSeleccionadas.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sube al menos una imagen')),
        );
        return;
      }

      final authProv = context.read<AuthProvider>();
      final listingsProv = context.read<ListingsProvider>();

      try {
        await listingsProv.createListing(
          vendedorId: authProv.user!.uid, // ID de Firebase Auth
          tipo: _tipoSeleccionado,
          titulo: _tituloController.text.trim(),
          descripcion: _descripcionController.text.trim(),
          precio: double.parse(_precioController.text.trim()),
          imagenes: _imagenesSeleccionadas,
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('¡Publicación creada con éxito!')),
          );
          context.pop(); // Regresar a la pantalla anterior
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<ListingsProvider>().isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Vender un Artículo')),
      body: isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Color(0xFF6200EA)),
                  SizedBox(height: 16),
                  Text('Subiendo imágenes y publicando...'),
                ],
              ),
            )
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  DropdownButtonFormField<String>(
                    value: _tipoSeleccionado,
                    decoration: const InputDecoration(labelText: 'Tipo de Publicación'),
                    items: const [
                      DropdownMenuItem(value: 'auto', child: Text('Vehículo')),
                      DropdownMenuItem(value: 'refaccion', child: Text('Refacción')),
                      DropdownMenuItem(value: 'insumo', child: Text('Insumo')),
                    ],
                    onChanged: (val) => setState(() => _tipoSeleccionado = val!),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _tituloController,
                    decoration: const InputDecoration(labelText: 'Título'),
                    validator: (val) => val!.isEmpty ? 'Requerido' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _precioController,
                    decoration: const InputDecoration(labelText: 'Precio (MXN)'),
                    keyboardType: TextInputType.number,
                    validator: (val) => val!.isEmpty ? 'Requerido' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descripcionController,
                    decoration: const InputDecoration(labelText: 'Descripción'),
                    maxLines: 4,
                    validator: (val) => val!.isEmpty ? 'Requerido' : null,
                  ),
                  const SizedBox(height: 24),
                  
                  // Galería de fotos
                  ElevatedButton.icon(
                    onPressed: _pickImages,
                    icon: const Icon(Icons.add_a_photo),
                    label: const Text('Agregar Fotos'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800]),
                  ),
                  const SizedBox(height: 16),
                  if (_imagenesSeleccionadas.isNotEmpty)
                    SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _imagenesSeleccionadas.length,
                        itemBuilder: (ctx, i) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Image.file(_imagenesSeleccionadas[i], width: 100, height: 100, fit: BoxFit.cover),
                          );
                        },
                      ),
                    ),
                  
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Publicar Ahora'),
                  ),
                ],
              ),
            ),
    );
  }
}