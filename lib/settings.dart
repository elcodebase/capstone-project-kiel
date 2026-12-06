import 'package:material_ui/material_ui.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'onboarding.dart';
import 'tema.dart';

class PengaturanPage extends StatelessWidget {
  const PengaturanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    final gelap = Theme.of(context).brightness == Brightness.dark;
    final String email = Hive.box('mood').get('email') ?? '-';

    return Scaffold(
      backgroundColor: warna.surfaceContainerLowest,
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        children: [
          _grup(context, 'LANGGANAN', [
            _menu(context, Icons.workspace_premium_outlined, 'Paket Langganan'),
            _menu(context, Icons.shopping_bag_outlined, 'Pulihkan Pembelian'),
          ]),
          _grup(context, 'PROFIL', [
            ListTile(
              leading: Icon(Icons.dark_mode_outlined, color: warna.primary),
              title: const Text('Mode Gelap'),
              trailing: Switch(value: gelap, onChanged: (nyala) => tema.value = nyala ? ThemeMode.dark : ThemeMode.light),
            ),
            _menu(context, Icons.translate, 'Ubah Bahasa'),
          ]),
          _grup(context, 'APLIKASI', [
            _menu(context, Icons.star_outline, 'Beri Rating'),
            _menu(context, Icons.chat_outlined, 'Dukungan dan Masukan'),
          ]),
          _grup(context, 'SOSIAL', [
            _menu(context, Icons.share_outlined, 'Bagikan ke Teman'),
            _menu(context, Icons.camera_alt_outlined, 'Ikuti Kami di Instagram'),
            _menu(context, Icons.facebook_outlined, 'Ikuti Kami di Facebook'),
          ]),
          _grup(context, 'TENTANG', [
            _menu(context, Icons.description_outlined, 'Kebijakan Privasi'),
            _menu(context, Icons.gavel_outlined, 'Syarat Penggunaan'),
            _menu(context, Icons.remove_circle_outline, 'Hapus Akun', warnaIkon: warna.error),
          ]),
          const SizedBox(height: 32),
          Center(
            child: OutlinedButton(
              onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const OnboardingPage()), (_) => false),
              child: const Text('Keluar'),
            ),
          ),
          const SizedBox(height: 16),
          Text(email, textAlign: TextAlign.center, style: TextStyle(color: warna.onSurfaceVariant)),
          Text('CHEERS 1.0.0', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: warna.onSurfaceVariant)),
        ],
      ),
    );
  }

  Widget _grup(BuildContext context, String judul, List<Widget> isi) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 20),
      Text(judul, style: const TextStyle(fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      Card(
        margin: EdgeInsets.zero,
        color: Theme.of(context).colorScheme.surface,
        elevation: 4,
        shadowColor: const Color(0x294F38BD),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(children: ListTile.divideTiles(context: context, tiles: isi).toList()),
      ),
    ],
  );

  Widget _menu(BuildContext context, IconData ikon, String judul, {Color? warnaIkon}) => ListTile(
    leading: Icon(ikon, color: warnaIkon ?? Theme.of(context).colorScheme.primary),
    title: Text(judul),
    trailing: const Icon(Icons.chevron_right),
    onTap: () {}, // belum ada halamannya
  );
}