import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/student.dart';
import 'edit_profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // initial sample student
  Student student = Student(
    name: 'Revania Putri',
    id: '20221001',
    major: 'Teknik Informatika',
    email: 'revania@example.com',
    imageUrl: 'https://i.pravatar.cc/300?img=47',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Biodata Mahasiswa'),
        actions: [
          IconButton(
            onPressed: () async {
              // show details using pushNamed (named route)
              await Navigator.pushNamed(context, '/details', arguments: student);
            },
            icon: const Icon(Icons.info_outline),
            tooltip: 'Lihat detail',
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Attractive header card with gradient and avatar
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(colors: [Colors.teal.shade600, Colors.teal.shade400]),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 8, offset: const Offset(0,4))],
              ),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Row(
                  children: [
                    // Avatar: prefer selected image bytes, else local svg
                    Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(44), color: Colors.white),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(44),
                        child: student.imageBytes != null
                            ? Image.memory(student.imageBytes!, fit: BoxFit.cover)
                            : Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.asset('assets/profile.svg', fit: BoxFit.contain),
                              ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Name and info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  student.name,
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                              ),
                              const Icon(Icons.school, color: Colors.white70),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text('NIM: ${student.id}', style: const TextStyle(color: Colors.white70)),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.book, size: 16, color: Colors.white70),
                              const SizedBox(width: 6),
                              Flexible(child: Text(student.major, style: const TextStyle(color: Colors.white70))),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.visibility),
                    label: const Text('Lihat Detail'),
                    onPressed: () {
                      // pushNamed (we already have an example in AppBar)
                      Navigator.pushNamed(context, '/details', arguments: student);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit Profil'),
                    onPressed: () async {
                      // Demonstrate Navigator.push (not named)
                      final result = await Navigator.push<Student?>(
                        context,
                        MaterialPageRoute(builder: (context) => EditProfilePage(student: student)),
                      );

                      if (result != null) {
                        setState(() {
                          student = result;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil diperbarui')));
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Small info area demonstrating icons and rows
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Kontak', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.email, size: 18),
                        const SizedBox(width: 8),
                        Expanded(child: Text(student.email)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
