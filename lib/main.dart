import 'package:flutter/material.dart';

void main() {
  runApp(const JadwalKelasApp());
}

class JadwalKelasApp extends StatelessWidget {
  const JadwalKelasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Jadwal Kelas',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const MainPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Map<String, String>> _jadwalList = [
    {
      'matkul': 'Pemrograman Perangkat Bergerak',
      'hari': 'Senin',
      'jam': '08:00 - 10:00'
    },
    {
      'matkul': 'Basis Data Lanjut',
      'hari': 'Rabu',
      'jam': '10:00 - 12:00'
    },
  ];

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      JadwalPage(jadwalList: _jadwalList),
      TambahJadwalPage(onTambah: _tambahJadwal),
    ]);
  }

  void _tambahJadwal(String matkul, String hari, String jam) {
    setState(() {
      _jadwalList.add({'matkul': matkul, 'hari': hari, 'jam': jam});
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Jadwal berhasil ditambahkan!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Jadwal Kelas'),
        centerTitle: true,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.indigo,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: 'Jadwal',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Tambah',
          ),
        ],
      ),
    );
  }
}

// ===================== HALAMAN 1 =====================
class JadwalPage extends StatelessWidget {
  final List<Map<String, String>> jadwalList;
  const JadwalPage({super.key, required this.jadwalList});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: jadwalList.length,
      padding: const EdgeInsets.all(12),
      itemBuilder: (context, index) {
        final jadwal = jadwalList[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          elevation: 3,
          child: ListTile(
            leading: const Icon(Icons.book, color: Colors.indigo),
            title: Text(
              jadwal['matkul']!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${jadwal['hari']} • ${jadwal['jam']}'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
        );
      },
    );
  }
}

// ===================== HALAMAN 2 =====================
class TambahJadwalPage extends StatefulWidget {
  final Function(String, String, String) onTambah;
  const TambahJadwalPage({super.key, required this.onTambah});

  @override
  State<TambahJadwalPage> createState() => _TambahJadwalPageState();
}

class _TambahJadwalPageState extends State<TambahJadwalPage> {
  final _formKey = GlobalKey<FormState>();
  final _matkulController = TextEditingController();
  final _hariController = TextEditingController();
  final _jamController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onTambah(
        _matkulController.text,
        _hariController.text,
        _jamController.text,
      );
      _matkulController.clear();
      _hariController.clear();
      _jamController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Image.network(
            'https://cdn-icons-png.flaticon.com/512/906/906343.png',
            width: 120,
          ),
          const SizedBox(height: 16),
          const Text(
            'Tambah Jadwal Baru',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
          ),
          const SizedBox(height: 16),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _matkulController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Mata Kuliah',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? 'Nama mata kuliah wajib diisi' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _hariController,
                  decoration: const InputDecoration(
                    labelText: 'Hari',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? 'Hari wajib diisi' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _jamController,
                  decoration: const InputDecoration(
                    labelText: 'Jam',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? 'Jam wajib diisi' : null,
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.save),
                  label: const Text('Simpan Jadwal'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}