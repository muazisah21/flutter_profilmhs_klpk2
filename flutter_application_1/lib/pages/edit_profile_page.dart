import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/student.dart';

class EditProfilePage extends StatefulWidget {
  final Student student;

  const EditProfilePage({super.key, required this.student});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _idCtrl;
  late final TextEditingController _majorCtrl;
  late final TextEditingController _emailCtrl;
  Uint8List? _pickedImage;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.student.name);
    _idCtrl = TextEditingController(text: widget.student.id);
    _majorCtrl = TextEditingController(text: widget.student.major);
    _emailCtrl = TextEditingController(text: widget.student.email);
    _pickedImage = widget.student.imageBytes;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _idCtrl.dispose();
    _majorCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final updated = widget.student.copyWith(
      name: _nameCtrl.text.trim(),
      id: _idCtrl.text.trim(),
      major: _majorCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      imageBytes: _pickedImage,
    );
    Navigator.pop(context, updated);
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery, maxWidth: 1200, maxHeight: 1200, imageQuality: 85);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    setState(() {
      _pickedImage = bytes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profil')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // image preview and picker
            Row(
              children: [
                if (_pickedImage != null)
                  Container(width: 72, height: 72, decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)), child: Image.memory(_pickedImage!, fit: BoxFit.cover))
                else
                  Container(width: 72, height: 72, decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.grey.shade200), child: const Icon(Icons.person, size: 40, color: Colors.grey)),
                const SizedBox(width: 12),
                ElevatedButton.icon(onPressed: _pickImage, icon: const Icon(Icons.camera_alt), label: const Text('Ganti Foto')),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama', prefixIcon: Icon(Icons.person)),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _idCtrl,
              decoration: const InputDecoration(labelText: 'NIM', prefixIcon: Icon(Icons.badge)),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _majorCtrl,
              decoration: const InputDecoration(labelText: 'Program Studi', prefixIcon: Icon(Icons.book)),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _emailCtrl,
              decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email)),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _save,
                    icon: const Icon(Icons.save),
                    label: const Text('Simpan'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
