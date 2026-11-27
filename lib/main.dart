import 'package:flutter/material.dart';
import 'nama_page.dart';
import 'preferences_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final service = PreferenceService();
  final gelap = await service.ambilTema();

  runApp(MyApp(gelapAwal: gelap));
}

class MyApp extends StatefulWidget {
  final bool gelapAwal;

  const MyApp({super.key, required this.gelapAwal});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final service = PreferenceService();
  late bool gelap;

  @override
  void initState() {
    super.initState();
    gelap = widget.gelapAwal;
  }

  Future<void> ubahTema() async {
    final temaBaru = !gelap;

    await service.simpanTema(temaBaru);

    if (!mounted) return;

    setState(() {
      gelap = temaBaru;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Data Pengguna',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: gelap ? ThemeMode.dark : ThemeMode.light,
      home: NamaPage(
        gelap: gelap,
        onUbahTema: ubahTema,
      ),
    );
  }
}