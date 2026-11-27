import 'package:flutter/material.dart';
import 'preferences_service.dart';

class NamaPage extends StatefulWidget {
  final bool gelap;
  final VoidCallback onUbahTema;

  const NamaPage({
    super.key,
    required this.gelap,
    required this.onUbahTema,
  });

  @override
  State<NamaPage> createState() => _NamaPageState();
}

class _NamaPageState extends State<NamaPage> {
  final controller = TextEditingController();
  final service = PreferenceService();

  String nama = '';
  bool memuat = true;
  bool menyimpan = false;

  @override
  void initState() {
    super.initState();
    tampilkanNama();
  }

  Future<void> tampilkanNama() async {
    try {
      final hasil = await service.ambilNama();

      if (!mounted) return;

      setState(() {
        nama = hasil;
        controller.text = hasil;
        memuat = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        memuat = false;
      });

      notifikasi('Gagal membaca nama', false);
    }
  }

  void notifikasi(String pesan, bool berhasil) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        backgroundColor: berhasil
            ? Colors.green.shade700
            : Colors.red.shade700,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> simpanNama() async {
    final input = controller.text.trim();

    if (input.isEmpty) {
      notifikasi('Masukkan nama terlebih dahulu', false);
      return;
    }

    setState(() {
      menyimpan = true;
    });

    try {
      final berhasil = await service.simpanNama(input);

      if (!mounted) return;

      if (berhasil) {
        setState(() {
          nama = input;
        });

        notifikasi('Nama berhasil disimpan', true);
      } else {
        notifikasi('Nama gagal disimpan', false);
      }
    } catch (e) {
      if (!mounted) return;
      notifikasi('Gagal menyimpan nama: $e', false);
    } finally {
      if (mounted) {
        setState(() {
          menyimpan = false;
        });
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Pengguna'),
        actions: [
          IconButton(
            tooltip: widget.gelap
                ? 'Mode terang'
                : 'Mode gelap',
            onPressed: widget.onUbahTema,
            icon: Icon(
              widget.gelap
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: memuat
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 500,
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.stretch,
                      children: [
                        Card(
                          elevation: 0,
                          color: warna.primaryContainer,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                CircleAvatar(
                                  radius: 36,
                                  backgroundColor:
                                      warna.primary,
                                  child: Icon(
                                    Icons.person,
                                    size: 40,
                                    color: warna.onPrimary,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  nama.isEmpty
                                      ? 'Belum ada nama'
                                      : 'Halo, $nama',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight:
                                        FontWeight.bold,
                                    color: warna
                                        .onPrimaryContainer,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  nama.isEmpty
                                      ? 'Simpan nama pengguna'
                                      : 'Nama tersimpan',
                                  style: TextStyle(
                                    color: warna
                                        .onPrimaryContainer,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          'Nama pengguna',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: controller,
                          textInputAction:
                              TextInputAction.done,
                          onSubmitted: (_) {
                            if (!menyimpan) simpanNama();
                          },
                          decoration: InputDecoration(
                            hintText: 'Masukkan nama',
                            prefixIcon: const Icon(
                              Icons.badge_outlined,
                            ),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          height: 50,
                          child: FilledButton.icon(
                            onPressed: menyimpan
                                ? null
                                : simpanNama,
                            icon: menyimpan
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child:
                                        CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(
                                    Icons.save_outlined,
                                  ),
                            label: Text(
                              menyimpan
                                  ? 'Menyimpan...'
                                  : 'Simpan Nama',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}