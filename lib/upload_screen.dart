import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final _titleController = TextEditingController();
  bool _isUploading = false;

  Future<void> _mockUploadAndInsert() async {
    if (_titleController.text.trim().isEmpty) return;
    setState(() => _isUploading = true);

    final supabase = Supabase.instance.client;
    final userEmail = supabase.auth.currentUser?.email ?? 'user';
    final username = userEmail.split('@')[0];

    try {
      // Simulación de URL del Bucket de Almacenamiento
      String mockVideoUrl = "https://your-supabase-project.supabase.co/storage/v1/object/public/videos/sample.mp4";

      await supabase.from('videos').insert({
        'title': _titleController.text.trim(),
        'video_url': mockVideoUrl,
        'creator_username': username,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('¡Video publicado exitosamente!')));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Subir Micro-Curso')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.video_library, size: 100, color: Colors.grey),
            const SizedBox(height: 24),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Título del video', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isUploading ? null : _mockUploadAndInsert,
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              child: _isUploading ? const CircularProgressIndicator() : const Text('Publicar Video'),
            )
          ],
        ),
      ),
    );
  }
}
