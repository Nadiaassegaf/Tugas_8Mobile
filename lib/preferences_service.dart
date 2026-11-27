import 'package:shared_preferences/shared_preferences.dart';

class PreferenceService {
  Future<bool> simpanNama(String nama) async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.setString('nama', nama);
  }

  Future<String> ambilNama() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('nama') ?? '';
  }

  Future<void> simpanTema(bool gelap) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('temaGelap', gelap);
  }

  Future<bool> ambilTema() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('temaGelap') ?? false;
  }
}