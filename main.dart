// Tugas Rutin 6: Wisata Sumatera Utara (versi 4: Wisata Akhir Pekan)
// Nama: ................  NIM: ................
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

// ---------------------------------------------------------------- Model

class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.kategori,
    required this.deskripsi,
    required this.tips,
    required this.ikon,
  });

  final String id;
  final String nama;
  final String lokasi;
  final String kategori;
  final String deskripsi;
  final String tips;
  final IconData ikon;
}

const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: '1',
    nama: 'Danau Toba',
    lokasi: 'Samosir dan sekitarnya',
    kategori: 'Danau',
    deskripsi:
        'Danau vulkanik terbesar di Asia Tenggara, tujuan utama wisata '
        'Sumatera Utara.',
    tips: 'Sisihkan minimal dua hari agar tidak terburu-buru.',
    ikon: Icons.waves,
  ),
  Destinasi(
    id: '2',
    nama: 'Bukit Lawang',
    lokasi: 'Kabupaten Langkat',
    kategori: 'Hutan',
    deskripsi:
        'Pintu masuk Taman Nasional Gunung Leuser yang terkenal dengan '
        'orangutan Sumatera.',
    tips: 'Ikuti arahan pemandu dan jangan memberi makan satwa.',
    ikon: Icons.forest,
  ),
  Destinasi(
    id: '3',
    nama: 'Istana Maimun',
    lokasi: 'Medan',
    kategori: 'Sejarah',
    deskripsi:
        'Istana Kesultanan Deli yang menjadi ikon wisata sejarah Kota Medan.',
    tips: 'Cocok dikunjungi sebagai persinggahan singkat di dalam kota.',
    ikon: Icons.castle,
  ),
  Destinasi(
    id: '4',
    nama: 'Pantai Cermin',
    lokasi: 'Serdang Bedagai',
    kategori: 'Pantai',
    deskripsi:
        'Pantai di Serdang Bedagai yang dapat dijangkau dari Medan untuk '
        'liburan singkat.',
    tips: 'Berangkat lebih awal untuk menghindari kepadatan akhir pekan.',
    ikon: Icons.beach_access,
  ),
  Destinasi(
    id: '5',
    nama: 'Gunung Sibayak',
    lokasi: 'Kabupaten Karo',
    kategori: 'Gunung',
    deskripsi:
        'Gunung berapi di Karo yang populer untuk pendakian singkat dan '
        'pemandian air panas di sekitarnya.',
    tips: 'Bawa jaket dan air minum yang cukup.',
    ikon: Icons.terrain,
  ),
  Destinasi(
    id: '6',
    nama: 'Pantai Lagundri',
    lokasi: 'Nias Selatan',
    kategori: 'Pantai',
    deskripsi:
        'Pantai berbentuk teluk di Nias Selatan yang terkenal dengan ombak '
        'untuk berselancar.',
    tips: 'Rencanakan perjalanan dengan memeriksa jadwal transportasi ke Nias.',
    ikon: Icons.surfing,
  ),
];

Destinasi? cariDestinasi(String? id) {
  for (final d in daftarDestinasi) {
    if (d.id == id) return d;
  }
  return null;
}

extension PaletDestinasi on ColorScheme {
  (Color, Color) palet(int i) => switch (i % 3) {
        0 => (tertiaryContainer, onTertiaryContainer),
        1 => (primaryContainer, onPrimaryContainer),
        _ => (secondaryContainer, onSecondaryContainer),
      };
}

// ---------------------------------------------------------------- Router

final _router = GoRouter(
  initialLocation: '/',
  errorBuilder: (context, state) =>
      HalamanTidakDitemukan(pesan: 'Alamat ${state.uri} tidak ada.'),
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => KerangkaNavigasi(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const DaftarDestinasi(),
              routes: [
                GoRoute(
                  path: 'destinasi/:id',
                  builder: (context, state) =>
                      DetailDestinasi(id: state.pathParameters['id']),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tentang',
              builder: (context, state) => const Tentang(),
            ),
          ],
        ),
      ],
    ),
  ],
);

void main() => runApp(const WisataApp());

class WisataApp extends StatelessWidget {
  const WisataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Wisata Sumatera Utara',
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.dark,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- Navigasi

/// MediaQuery: keputusan tingkat aplikasi (lebar seluruh jendela).
class KerangkaNavigasi extends StatelessWidget {
  const KerangkaNavigasi({super.key, required this.shell});

  final StatefulNavigationShell shell;

  void _pilih(int i) =>
      shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.sizeOf(context).width;

    if (lebar >= 840) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _pilih,
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore),
                  label: Text('Destinasi'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.info_outline),
                  selectedIcon: Icon(Icons.info),
                  label: Text('Tentang'),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: shell),
          ],
        ),
      );
    }

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _pilih,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Destinasi',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'Tentang',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- Daftar

class DaftarDestinasi extends StatelessWidget {
  const DaftarDestinasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wisata Akhir Pekan')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final kolom = switch (constraints.maxWidth) {
            < 600 => 2,
            < 900 => 3,
            _ => 4,
          };
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: kolom,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 180,
            ),
            itemCount: daftarDestinasi.length,
            itemBuilder: (context, i) =>
                KartuDestinasi(destinasi: daftarDestinasi[i], indeks: i),
          );
        },
      ),
    );
  }
}

/// Seluruh kartu adalah Stack: latar, ikon besar, teks, lalu lapisan InkWell.
class KartuDestinasi extends StatelessWidget {
  const KartuDestinasi({
    super.key,
    required this.destinasi,
    required this.indeks,
  });

  final Destinasi destinasi;
  final int indeks;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;
    final (latar, isi) = skema.palet(indeks);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(child: ColoredBox(color: latar)),
          Positioned(
            right: -16,
            top: -8,
            child: Icon(
              destinasi.ikon,
              size: 110,
              color: isi.withValues(alpha: 0.25),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  destinasi.kategori.toUpperCase(),
                  style: teks.labelSmall?.copyWith(color: isi),
                ),
                Text(
                  destinasi.nama,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: teks.titleMedium?.copyWith(color: isi),
                ),
                Text(
                  destinasi.lokasi,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: teks.bodySmall?.copyWith(color: isi),
                ),
              ],
            ),
          ),
          Positioned.fill(
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                // push: halaman detail ditumpuk di atas daftar.
                onTap: () => context.push('/destinasi/${destinasi.id}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- Detail

class DetailDestinasi extends StatelessWidget {
  const DetailDestinasi({super.key, required this.id});

  final String? id;

  @override
  Widget build(BuildContext context) {
    final d = cariDestinasi(id);
    if (d == null) {
      return HalamanTidakDitemukan(pesan: 'Destinasi "$id" tidak ditemukan.');
    }
    final indeks = daftarDestinasi.indexOf(d);

    return Scaffold(
      appBar: AppBar(title: Text(d.nama, overflow: TextOverflow.ellipsis)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final hero = HeroDestinasi(destinasi: d, indeks: indeks);

          // Lebar: hero melintang di atas, dua kartu berdampingan di bawahnya.
          if (constraints.maxWidth >= 700) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SizedBox(height: 220, child: hero),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: KartuTentang(destinasi: d),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: SingleChildScrollView(
                            child: KartuTips(destinasi: d),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          // Sempit: semuanya ditumpuk dalam satu daftar yang bisa digulir.
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SizedBox(height: 220, child: hero),
              const SizedBox(height: 16),
              KartuTentang(destinasi: d),
              const SizedBox(height: 12),
              KartuTips(destinasi: d),
            ],
          );
        },
      ),
    );
  }
}

class HeroDestinasi extends StatelessWidget {
  const HeroDestinasi({super.key, required this.destinasi, required this.indeks});

  final Destinasi destinasi;
  final int indeks;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;
    final (latar, isi) = skema.palet(indeks);

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Positioned.fill(child: ColoredBox(color: latar)),
          Positioned(
            right: -10,
            bottom: -30,
            child: Icon(
              destinasi.ikon,
              size: 190,
              color: isi.withValues(alpha: 0.25),
            ),
          ),
          Positioned(
            left: 20,
            bottom: 20,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  destinasi.kategori.toUpperCase(),
                  style: teks.labelMedium?.copyWith(color: isi),
                ),
                Text(
                  destinasi.nama,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: teks.headlineMedium?.copyWith(color: isi),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class KartuTentang extends StatelessWidget {
  const KartuTentang({super.key, required this.destinasi});

  final Destinasi destinasi;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.place),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(destinasi.lokasi, style: teks.titleMedium),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(destinasi.deskripsi, style: teks.bodyLarge),
          ],
        ),
      ),
    );
  }
}

class KartuTips extends StatelessWidget {
  const KartuTips({super.key, required this.destinasi});

  final Destinasi destinasi;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.tips_and_updates_outlined),
                const SizedBox(width: 8),
                Text('Tips', style: teks.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            Text(destinasi.tips, style: teks.bodyLarge),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () => context.canPop() ? context.pop() : context.go('/'),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- Tentang

class Tentang extends StatelessWidget {
  const Tentang({super.key});

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Wisata Sumatera Utara', style: teks.headlineSmall),
              const SizedBox(height: 8),
              const Text(
                'Rekomendasi destinasi untuk akhir pekan di Sumatera Utara. Tugas Rutin 6 '
                'Pemrograman Mobile: layout responsif dan navigasi go_router.',
              ),
              const SizedBox(height: 16),
              const Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.person),
                      title: Text('Ananda Syafika'),
                      subtitle: Text('Pembuat'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.badge),
                      title: Text('4241250006'),
                      subtitle: Text('NIM'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.code),
                      title: Text('Flutter, material_ui, go_router'),
                      subtitle: Text('Teknologi'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- 404

class HalamanTidakDitemukan extends StatelessWidget {
  const HalamanTidakDitemukan({super.key, required this.pesan});

  final String pesan;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('404')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.explore_off, size: 72),
              const SizedBox(height: 16),
              Text('Halaman tidak ditemukan', style: teks.headlineSmall),
              const SizedBox(height: 8),
              Text(pesan, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.go('/'),
                child: const Text('Ke beranda'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
