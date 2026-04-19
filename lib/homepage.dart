import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// ini file utama tugas kuliah pemrograman mobile
// deadline minggu depan tapi gue mulai sekarang biar gak panik
// semoga dosen gak terlalu strict ngeceknya wkwk

void main() {
  runApp(MyApp());
  // gatau kenapa harus runApp, pokoknya ini yang bikin app jalan
}

// ini widget utama yang pertama kali dipanggil
// nyontek struktur ini dari modul praktikum semester lalu
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediGosby',
      debugShowCheckedModeBanner: false, // biar gak ada tulisan debug merah di pojok
      theme: ThemeData(
        primaryColor: Colors.teal,
        // gatau bedanya primaryColor sama colorScheme tapi yang penting jalan
      ),
      home: HalamanHome(),
    );
  }
}

// ===================== DATA RS =====================
// ini gue bikin manual dulu, nanti katanya bisa pakai API
// tapi belum ngerti cara pakai http package jadi hardcode dulu hehe

// gue bikin class dulu buat nyimpen data RS
// belajar ini dari bab OOP semester 2
class DataRS {
  String namaRS;
  String kategori;
  String spesialis;
  String alamat;
  String deskripsi;
  String noWa;
  String website;
  String urlGmaps;
  String urlFoto;
  Color warnaKat; // warna per kategori biar keliatan beda-beda

  // konstruktor, harus nulis ini katanya biar bisa bikin objek
  DataRS({
    required this.namaRS,
    required this.kategori,
    required this.spesialis,
    required this.alamat,
    required this.deskripsi,
    required this.noWa,
    required this.website,
    required this.urlGmaps,
    required this.urlFoto,
    required this.warnaKat,
  });
}

// ini list semua RS-nya, capek banget ngetik ini satu-satu
// tapi harus lengkap katanya pak dosen
List<DataRS> semuaRumahSakit = [

  // ---- KATEGORI JANTUNG ----
  DataRS(
    namaRS: 'PPJT - RSUD Dr. Soetomo',
    kategori: 'Jantung',
    spesialis: 'Jantung & Kardiovaskular',
    alamat: 'Jl. Mayjen Prof. Dr. Moestopo No.6-8, Surabaya',
    deskripsi: 'Pusat rujukan utama untuk kasus jantung di Indonesia Timur dengan fasilitas bedah jantung dan kateterisasi yang sangat lengkap.',
    noWa: '6281234567001',
    website: 'https://rsuddrsoetomo.jatimprov.go.id',
    urlGmaps: 'https://maps.google.com/?q=RSUD+Dr+Soetomo+Surabaya',
    urlFoto: 'https://www.suarasurabaya.net/wp-content/uploads/2015/03/kk148567_clip10.jpg',
    warnaKat: Colors.red,
  ),
  DataRS(
    namaRS: 'RS Premier Surabaya',
    kategori: 'Jantung',
    spesialis: 'Heart & Vascular Centre',
    alamat: 'Jl. Nginden Intan Barat No.1, Surabaya',
    deskripsi: 'Layanan unggulan jantung terpadu, mulai dari konsultasi, diagnostik, hingga tindakan bedah jantung oleh tim dokter berpengalaman.',
    noWa: '6281234567002',
    website: 'https://rspremiersrby.com',
    urlGmaps: 'https://maps.google.com/?q=RS+Premier+Surabaya',
    urlFoto: 'https://www.rspremiersurabaya.com/cfind/source/images/surabaya/rumah-sakit-premier-surabaya-nologo.png',
    warnaKat: Colors.red,
  ),
  DataRS(
    namaRS: 'RS Bhayangkara H.S. Samsoeri',
    kategori: 'Jantung',
    spesialis: 'Unit Intervensi Kardiologi',
    alamat: 'Jl. Ahmad Yani No.116, Surabaya',
    deskripsi: 'Dikenal memiliki Unit Pelayanan Intervensi Kardiologi yang komprehensif bagi pasien umum maupun anggota Polri.',
    noWa: '6281234567003',
    website: 'https://rsbhayangkara-sby.com',
    urlGmaps: 'https://maps.google.com/?q=RS+Bhayangkara+Surabaya',
    urlFoto: 'https://seremonia.id/wp-content/uploads/2022/05/Cara-Pendaftaran-Online-di-RS-Bhayangkara-Surabaya.jpg',
    warnaKat: Colors.red,
  ),
  DataRS(
    namaRS: 'National Hospital',
    kategori: 'Jantung',
    spesialis: 'Cardiovascular Center',
    alamat: 'Jl. Wijaya Kusuma No.3, Surabaya Barat',
    deskripsi: 'Layanan diagnostik canggih seperti Cath Lab dengan tim dokter spesialis jantung untuk penanganan penyakit jantung koroner.',
    noWa: '6281234567004',
    website: 'https://national-hospital.org',
    urlGmaps: 'https://maps.google.com/?q=National+Hospital+Surabaya',
    urlFoto: 'https://national-hospital.com/storage/ugc/pages/61f2575308126-gedung-national-hospital-1-md.webp',
    warnaKat: Colors.red,
  ),

  // ---- KATEGORI KANKER ----
  DataRS(
    namaRS: 'RS Onkologi Surabaya',
    kategori: 'Kanker',
    spesialis: 'Onkologi & Kanker',
    alamat: 'Jl. Karimunjawa No.1, Surabaya',
    deskripsi: 'RS khusus yang memfokuskan diri pada penanganan kanker, terutama kanker payudara dan ginekologi dengan pendekatan multidisiplin.',
    noWa: '6281234567005',
    website: 'https://rsonkologi-surabaya.com',
    urlGmaps: 'https://maps.google.com/?q=RS+Onkologi+Surabaya',
    urlFoto: 'https://tse3.mm.bing.net/th/id/OIP.ji-C-jACnJU_hFD7hZS_6AHaE8?rs=1&pid=ImgDetMain&o=7&rm=3',
    warnaKat: Colors.purple,
  ),
  DataRS(
    namaRS: 'Adi Husada Cancer Center',
    kategori: 'Kanker',
    spesialis: 'Onkologi Terpadu',
    alamat: 'Jl. Undaan Kulon No.4, Surabaya',
    deskripsi: 'Pusat layanan kanker terintegrasi swasta pertama di Indonesia Timur dengan radioterapi, kemoterapi, dan skrining kanker.',
    noWa: '6281234567006',
    website: 'https://adihusada.com',
    urlGmaps: 'https://maps.google.com/?q=Adi+Husada+Cancer+Center+Surabaya',
    urlFoto: 'https://i.ytimg.com/vi/DREp6uqfjO4/maxresdefault.jpg',
    warnaKat: Colors.purple,
  ),
  DataRS(
    namaRS: 'PPLK - RSUD Dr. Soetomo',
    kategori: 'Kanker',
    spesialis: 'Pusat Layanan Kanker',
    alamat: 'Jl. Mayjen Prof. Dr. Moestopo No.6-8, Surabaya',
    deskripsi: 'Fasilitas lengkap untuk penanganan berbagai jenis kanker sebagai RS rujukan nasional, melayani pasien BPJS maupun umum.',
    noWa: '6281234567007',
    website: 'https://rsuddrsoetomo.jatimprov.go.id',
    urlGmaps: 'https://maps.google.com/?q=RSUD+Dr+Soetomo+Surabaya',
    urlFoto: 'https://www.suarasurabaya.net/wp-content/uploads/2015/03/kk148567_clip10.jpg',
    warnaKat: Colors.purple,
  ),
  DataRS(
    namaRS: 'RSPAL Dr. Ramelan',
    kategori: 'Kanker',
    spesialis: 'Onkologi Bedah & Kemoterapi',
    alamat: 'Jl. Gadung No.1, Surabaya',
    deskripsi: 'Fasilitas pelayanan onkologi lengkap, termasuk bedah tumor dan kemoterapi yang sudah sangat berpengalaman.',
    noWa: '6281234567008',
    website: 'https://rspalramelan.com',
    urlGmaps: 'https://maps.google.com/?q=RSPAL+Dr+Ramelan+Surabaya',
    urlFoto: 'https://rspaldrramelan.com/uploads/2023-06-11%2004-09-31%20---4uzHc.jpg',
    warnaKat: Colors.purple,
  ),

  // ---- KATEGORI GIGI ----
  DataRS(
    namaRS: 'RSGM Universitas Airlangga',
    kategori: 'Gigi',
    spesialis: 'Gigi & Mulut Spesialis',
    alamat: 'Jl. Prof. Dr. Moestopo No.47, Surabaya',
    deskripsi: 'RS gigi dan mulut pendidikan utama di Surabaya: ortodonsia, bedah mulut, konservasi gigi, dan berbagai spesialisasi lainnya.',
    noWa: '6281234567009',
    website: 'https://rsgm.unair.ac.id',
    urlGmaps: 'https://maps.google.com/?q=RSGM+Universitas+Airlangga+Surabaya',
    urlFoto: 'https://cdn.antaranews.com/cache/730x487/2021/09/16/RSGM-1.jpg',
    warnaKat: Colors.blue,
  ),
  DataRS(
    namaRS: 'RSGM Nala Husada',
    kategori: 'Gigi',
    spesialis: 'Gigi Kelautan & Mulut',
    alamat: 'Jl. Arif Rahman Hakim No.150, Surabaya',
    deskripsi: 'Pelayanan kesehatan gigi dan mulut dengan keunggulan di bidang kesehatan gigi kelautan/kemaritiman (Universitas Hang Tuah).',
    noWa: '6281234567010',
    website: 'https://rsgmnalahusada.com',
    urlGmaps: 'https://maps.google.com/?q=RSGM+Nala+Husada+Surabaya',
    urlFoto: 'https://rsgmnalahusada.com/wp-content/uploads/2024/10/Gd.-Laksamana-Nala-RSGM-Nala-Husada-Copy-1024x683.jpg',
    warnaKat: Colors.blue,
  ),
  DataRS(
    namaRS: 'Mayapada Hospital Surabaya',
    kategori: 'Gigi',
    spesialis: 'Klinik Gigi 15 Sub-Spesialisasi',
    alamat: 'Jl. Raya Nginden No.99, Surabaya',
    deskripsi: 'Layanan gigi teknologi bertekanan negatif pertama di Jawa Timur, mencakup 15 sub-spesialisasi dokter gigi.',
    noWa: '6281234567011',
    website: 'https://mayapadahospital.com/surabaya',
    urlGmaps: 'https://maps.google.com/?q=Mayapada+Hospital+Surabaya',
    urlFoto: 'https://mayapadahospital.com/images/news/Mayapada%20Hospital%20Surabaya.jpg',
    warnaKat: Colors.blue,
  ),
  DataRS(
    namaRS: 'Poli Gigi RS Siloam Surabaya',
    kategori: 'Gigi',
    spesialis: 'Gigi Estetika & Bedah Mulut',
    alamat: 'Jl. Raya Gubeng No.70, Surabaya',
    deskripsi: 'Tim dokter gigi spesialis lengkap untuk estetika maupun bedah mulut dengan standar internasional.',
    noWa: '6281234567012',
    website: 'https://siloamhospitals.com/surabaya',
    urlGmaps: 'https://maps.google.com/?q=RS+Siloam+Surabaya',
    urlFoto: 'https://tetra.co.id/assets/images/project/siloam_hospital__surabaya_52a.jpg',
    warnaKat: Colors.blue,
  ),

  // ---- KATEGORI IBU & ANAK ----
  DataRS(
    namaRS: 'RSIA Kendangsari MERR',
    kategori: 'Ibu & Anak',
    spesialis: 'Ibu & Anak',
    alamat: 'Jl. Kendangsari MERR No.9, Surabaya',
    deskripsi: 'Sangat populer untuk layanan persalinan, program hamil, serta klinik tumbuh kembang anak dengan dokter berpengalaman.',
    noWa: '6281234567013',
    website: 'https://rsiakendangsari.com',
    urlGmaps: 'https://maps.google.com/?q=RSIA+Kendangsari+MERR+Surabaya',
    urlFoto: 'https://1.bp.blogspot.com/-jKWQgFWhaT0/YYzliqLaR2I/AAAAAAAAUCM/vxp7KfRkYwgPlyizt6qjU6-4LqSU_eHvQCLcBGAsYHQ/s997/RSIA%2BKendangsari%2BMERR%2BJAdwal%2BPraktek%2BDokter.jpg',
    warnaKat: Colors.orange,
  ),

  // ---- KATEGORI MATA ----
  DataRS(
    namaRS: 'RS Mata Masyarakat Jawa Timur',
    kategori: 'Mata',
    spesialis: 'Mata Spesialis',
    alamat: 'Jl. Gayungsari Timur No.40, Surabaya',
    deskripsi: 'RS khusus milik pemerintah sebagai pusat rujukan berbagai penyakit mata dan tindakan katarak.',
    noWa: '6281234567014',
    website: 'https://rsmata.jatimprov.go.id',
    urlGmaps: 'https://maps.google.com/?q=RS+Mata+Masyarakat+Jawa+Timur+Surabaya',
    urlFoto: 'https://mail.rsmm.jatimprov.go.id/assets/img/slide/gedung-baru.jpg',
    warnaKat: Colors.teal,
  ),

  // ---- KATEGORI UMUM ----
  // ini gue tambahin beberapa RS umum yang terkenal di Surabaya
  DataRS(
    namaRS: 'RS Graha Amerta',
    kategori: 'Umum',
    spesialis: 'Rumah Sakit Umum',
    alamat: 'Jl. Mayjen Prof. Dr. Moestopo No.6-8, Surabaya',
    deskripsi: 'RS umum kelas A milik pemerintah yang menyediakan layanan kesehatan lengkap untuk seluruh lapisan masyarakat Surabaya.',
    noWa: '6281234567015',
    website: 'https://grahaamertha.com',
    urlGmaps: 'https://maps.google.com/?q=RS+Graha+Amerta+Surabaya',
    urlFoto: 'https://www.suarasurabaya.net/wp-content/uploads/2015/09/kk159177_clip10.jpg',
    warnaKat: Colors.green,
  ),
  DataRS(
    namaRS: 'RS William Booth',
    kategori: 'Umum',
    spesialis: 'Rumah Sakit Umum',
    alamat: 'Jl. Diponegoro No.34, Surabaya',
    deskripsi: 'RS umum swasta yang sudah lama berdiri di Surabaya dengan layanan kesehatan komprehensif dan terpercaya.',
    noWa: '6281234567016',
    website: 'https://rswilliambooth.com',
    urlGmaps: 'https://maps.google.com/?q=RS+William+Booth+Surabaya',
    urlFoto: 'https://cloud.jpnn.com/photo/jatim/news/normal/2022/01/03/rs-william-booth-surabaya-yang-terletak-di-jl-raya-diponegor-chrx.jpg',
    warnaKat: Colors.green,
  ),
  DataRS(
    namaRS: 'RS PHC Surabaya',
    kategori: 'Umum',
    spesialis: 'Rumah Sakit Umum',
    alamat: 'Jl. Prapat Kurung Selatan No.1, Surabaya',
    deskripsi: 'RS umum modern milik Pelindo dengan fasilitas lengkap dan dokter spesialis berbagai bidang.',
    noWa: '6281234567017',
    website: 'https://rsphc.co.id',
    urlGmaps: 'https://maps.google.com/?q=RS+PHC+Surabaya',
    urlFoto: 'https://www.harianamanah.id/wp-content/uploads/2019/10/Rumah-Sakit-PHC-Surabaya.jpg',
    warnaKat: Colors.green,
  ),
  DataRS(
    namaRS: 'RS Islam Surabaya A. Yani',
    kategori: 'Umum',
    spesialis: 'Rumah Sakit Umum',
    alamat: 'Jl. Ahmad Yani No.2-4, Surabaya',
    deskripsi: 'RS umum berbasis Islam yang melayani masyarakat dengan pelayanan prima dan nuansa Islami yang kental.',
    noWa: '6281234567018',
    website: 'https://rsisurabaya.com',
    urlGmaps: 'https://maps.google.com/?q=RS+Islam+A+Yani+Surabaya',
    urlFoto: 'https://asset-2.tstatic.net/jatim/foto/bank/images/RS-Islam-Surabaya-AYani-merupakan-salah-satu-bentuk-metamorfosa.jpg',
    warnaKat: Colors.green,
  ),
  DataRS(
    namaRS: 'RS Husada Utama',
    kategori: 'Umum',
    spesialis: 'Rumah Sakit Umum',
    alamat: 'Jl. Prof. Dr. Moestopo No.31-35, Surabaya',
    deskripsi: 'RS umum swasta terkemuka di Surabaya Utara dengan layanan 24 jam dan berbagai fasilitas penunjang medis.',
    noWa: '6281234567019',
    website: 'https://rshusadautama.com',
    urlGmaps: 'https://maps.google.com/?q=RS+Husada+Utama+Surabaya',
    urlFoto: 'https://www.bambideal.id/wp-content/uploads/2019/07/RS-Husada-Utama-Surabaya.jpg',
    warnaKat: Colors.green,
  ),
];

// ===================== HALAMAN HOME =====================
// ini halaman pertama yang muncul waktu app dibuka
// desainnya gue bikin sendiri, agak lama mikirin layoutnya

class HalamanHome extends StatefulWidget {
  @override
  State<HalamanHome> createState() => _HalamanHomeState();
}

class _HalamanHomeState extends State<HalamanHome> {

  // kata kunci buat search, awalnya kosong
  String kataCari = '';

  // controller buat textfield search di dialog
  TextEditingController controllerCari = TextEditingController();

  // fungsi ini buat filter RS waktu search
  // nyontek dari tutorial youtube flutter search
  List<DataRS> filterRS(String keyword) {
    if (keyword == '') {
      return semuaRumahSakit; // kalau kosong tampil semua
    }
    List<DataRS> hasil = [];
    for (var rs in semuaRumahSakit) {
      // cek apakah nama atau kategori mengandung keyword
      if (rs.namaRS.toLowerCase().contains(keyword.toLowerCase()) ||
          rs.kategori.toLowerCase().contains(keyword.toLowerCase()) ||
          rs.spesialis.toLowerCase().contains(keyword.toLowerCase())) {
        hasil.add(rs);
      }
    }
    return hasil;
    // gue yakin ini bisa dipersingkat tapi gatau caranya lol
  }

  // fungsi buat tampilkan popup search
  void showSearch() {
    controllerCari.clear();
    kataCari = '';

    showDialog(
      context: context,
      builder: (context) {
        // ini harus StatefulBuilder biar setState jalan di dalam dialog
        // ini yang paling lama gue carinya, hampir nyerah
        return StatefulBuilder(builder: (ctx, setStateDlg) {
          List<DataRS> hasilCari = filterRS(kataCari);

          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            title: Row(
              children: [
                Icon(Icons.search, color: Colors.teal),
                SizedBox(width: 8),
                Text('Cari RS', style: TextStyle(fontSize: 16)),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              height: 380,
              child: Column(
                children: [
                  // kolom pencarian
                  TextField(
                    controller: controllerCari,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: 'Ketik nama atau kategori RS...',
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon: Icon(Icons.search, size: 18),
                    ),
                    onChanged: (val) {
                      setStateDlg(() {
                        kataCari = val;
                      });
                    },
                  ),
                  SizedBox(height: 8),
                  // info jumlah hasil
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      hasilCari.isEmpty ? 'Tidak ada hasil' : '${hasilCari.length} RS ditemukan',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ),
                  SizedBox(height: 4),
                  // list hasilnya
                  Expanded(
                    child: ListView.builder(
                      itemCount: hasilCari.length,
                      itemBuilder: (context, i) {
                        DataRS rs = hasilCari[i];
                        return InkWell( // gue pakai InkWell biar ada efek ripple
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HalamanDetail(dataRS: rs),
                              ),
                            );
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              children: [
                                // foto kecil
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.network(
                                    rs.urlFoto,
                                    width: 40,
                                    height: 40,
                                    fit: BoxFit.cover,
                                    errorBuilder: (c, e, s) => Container(
                                      width: 40,
                                      height: 40,
                                      color: rs.warnaKat.withOpacity(0.2),
                                      child: Icon(Icons.local_hospital, size: 20, color: rs.warnaKat),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        rs.namaRS,
                                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        rs.kategori,
                                        style: TextStyle(fontSize: 11, color: rs.warnaKat),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Tutup'),
              ),
            ],
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F4F0),

      // ---- DRAWER ----
      // gue buat drawer buat navigasi antar kategori
      drawer: Drawer(
        child: Column(
          children: [
            // bagian atas drawer (header hijau)
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 50, bottom: 20, left: 20, right: 20),
              color: Colors.teal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ikon logo
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.local_hospital, color: Colors.teal, size: 28),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'MediGosby',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Info RS di Kota Surabaya',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),

            // isi drawer (list menu kategori)
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 6),
                    child: Text(
                      'Pilih Kategori RS',
                      style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold),
                    ),
                  ),
                  // menu jantung
                  _buatMenuDrawer(
                    ikon: Icons.favorite,
                    warna: Colors.red,
                    label: 'RS Jantung',
                    kat: 'Jantung',
                  ),
                  // menu gigi
                  _buatMenuDrawer(
                    ikon: Icons.mood,
                    warna: Colors.blue,
                    label: 'RS Gigi & Mulut',
                    kat: 'Gigi',
                  ),
                  // menu kanker
                  _buatMenuDrawer(
                    ikon: Icons.biotech,
                    warna: Colors.purple,
                    label: 'RS Kanker',
                    kat: 'Kanker',
                  ),
                  // menu ibu & anak
                  _buatMenuDrawer(
                    ikon: Icons.child_care,
                    warna: Colors.orange,
                    label: 'RS Ibu & Anak',
                    kat: 'Ibu & Anak',
                  ),
                  // menu mata
                  _buatMenuDrawer(
                    ikon: Icons.visibility,
                    warna: Colors.teal,
                    label: 'RS Mata',
                    kat: 'Mata',
                  ),
                  // menu umum
                  _buatMenuDrawer(
                    ikon: Icons.local_hospital,
                    warna: Colors.green,
                    label: 'RS Umum',
                    kat: 'Umum',
                  ),
                  Divider(),
                  // tentang app
                  ListTile(
                    leading: Icon(Icons.info_outline, color: Colors.grey),
                    title: Text('Tentang Aplikasi', style: TextStyle(fontSize: 14)),
                    onTap: () {
                      Navigator.pop(context);
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: Text('MediGosby'),
                          content: Text('Aplikasi informasi Rumah Sakit di Kota Surabaya.\n\nDibuat untuk tugas kuliah Pemrograman Mobile Semester 3.'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx), child: Text('OK'))
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ---- APP BAR ----
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        title: Text(
          'MediGosby',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        // tombol hamburger (leading otomatis dari drawer)
        // tapi harus wrap pake Builder biar Scaffold.of bisa dipanggil
        leading: Builder(
          builder: (ctx) {
            return IconButton(
              icon: Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(ctx).openDrawer();
              },
            );
          },
        ),
        actions: [
          // tombol search di pojok kanan
          IconButton(
            icon: Icon(Icons.search),
            onPressed: showSearch,
          ),
        ],
        elevation: 2,
      ),

      // ---- ISI HALAMAN (BODY) ----
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---- BANNER ATAS ----
            // ini gue bikin sendiri biar ada welcome message
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(20, 20, 20, 30),
              decoration: BoxDecoration(
                color: Colors.teal,
                // bikin sudut bawah melengkung, nyontek dari tutorial
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selamat Datang 👋',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Temukan RS\ndi Surabaya',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      height: 1.2, // jarak antar baris
                    ),
                  ),
                  SizedBox(height: 16),
                  // tombol cari, kalau diklik buka search
                  // ini BUKAN TextField beneran, cuma tampilannya aja
                  // biar keliatan ada search bar di banner
                  GestureDetector(
                    onTap: showSearch,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey, size: 18),
                          SizedBox(width: 8),
                          Text(
                            'Cari nama rumah sakit...',
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // ---- JUDUL SECTION ----
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Kategori Layanan',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: 12),

            // ---- GRID KATEGORI ----
            // ini bagian yang paling susah buat gue
            // nyoba pakai GridView.count karena lebih gampang dari GridView.builder
            // tapi akhirnya pakai .builder biar dinamis jumlah itemnya
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true, // ini wajib kalau GridView di dalam SingleChildScrollView
                physics: NeverScrollableScrollPhysics(), // biar scrollnya tetap di parent
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.0, // ini buat ngatur rasio lebar:tinggi tiap card
                ),
                itemCount: _daftarKategori.length,
                itemBuilder: (context, index) {
                  Map<String, dynamic> kat = _daftarKategori[index];

                  // hitung berapa RS di kategori ini
                  int jumlahRS = semuaRumahSakit
                      .where((rs) => rs.kategori == kat['nama'])
                      .length;

                  return _buatKartuKategori(
                    namaKat: kat['nama'],
                    ikon: kat['ikon'],
                    warna: kat['warna'],
                    jumlah: jumlahRS,
                  );
                },
              ),
            ),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // data kategori buat ditampilin di grid
  // ini gue taruh di sini bukan di luar class, biar gak lupa
  // harusnya di luar class mungkin tapi takut error kalau dipindah
  final List<Map<String, dynamic>> _daftarKategori = [
    {'nama': 'Jantung', 'ikon': Icons.favorite, 'warna': Colors.red},
    {'nama': 'Kanker', 'ikon': Icons.biotech, 'warna': Colors.purple},
    {'nama': 'Gigi', 'ikon': Icons.mood, 'warna': Colors.blue},
    {'nama': 'Ibu & Anak', 'ikon': Icons.child_care, 'warna': Colors.orange},
    {'nama': 'Mata', 'ikon': Icons.visibility, 'warna': Colors.teal},
    {'nama': 'Umum', 'ikon': Icons.local_hospital, 'warna': Colors.green},
  ];

  // fungsi buat bikin tiap kartu kategori di grid
  // gue pisahin biar kode di build gak terlalu panjang
  Widget _buatKartuKategori({
    required String namaKat,
    required IconData ikon,
    required Color warna,
    required int jumlah,
  }) {
    return GestureDetector(
      onTap: () {
        // kalau diklik, pindah ke halaman list RS sesuai kategori
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HalamanListRS(kategoriDipilih: namaKat),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          // ini shadow biar keliatan kayak card yang timbul sedikit
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
          // garis tipis atas yang berwarna sesuai kategori
          // ini gue suka desainnya hehe
          border: Border(
            top: BorderSide(color: warna, width: 3),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // lingkaran ikon
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: warna.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(ikon, color: warna, size: 26),
            ),
            SizedBox(height: 12),
            Text(
              namaKat == 'Gigi' ? 'Gigi & Mulut' : namaKat,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4),
            Text(
              '$jumlah RS tersedia',
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  // widget untuk item di drawer
  // ini refactor kecil biar gak copas terus
  Widget _buatMenuDrawer({
    required IconData ikon,
    required Color warna,
    required String label,
    required String kat,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: warna.withOpacity(0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(ikon, color: warna, size: 18),
      ),
      title: Text(label, style: TextStyle(fontSize: 13)),
      trailing: Icon(Icons.chevron_right, size: 16, color: Colors.grey),
      onTap: () {
        Navigator.pop(context); // tutup drawer dulu
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HalamanListRS(kategoriDipilih: kat),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    controllerCari.dispose(); // bersiin controller biar gak memory leak
    super.dispose();
  }
}


// ===================== HALAMAN LIST RS =====================
// halaman ini nampilin daftar RS berdasarkan kategori yang dipilih
// ini yang paling mirip gambar dari referensi dosen

class HalamanListRS extends StatelessWidget {
  final String kategoriDipilih;

  // constructor, harus ada buat nerima data dari halaman sebelumnya
  HalamanListRS({required this.kategoriDipilih});

  @override
  Widget build(BuildContext context) {
    // filter dulu RS berdasarkan kategori
    List<DataRS> listFiltered = semuaRumahSakit
        .where((rs) => rs.kategori == kategoriDipilih)
        .toList();

    // ambil warna kategori dari RS pertama di list
    // ini cara singkat tapi mungkin ada cara yang lebih bener
    Color warnaHeader = listFiltered.isNotEmpty ? listFiltered[0].warnaKat : Colors.teal;

    return Scaffold(
      backgroundColor: Color(0xFFF0F4F0),
      appBar: AppBar(
        backgroundColor: warnaHeader,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          kategoriDipilih == 'Gigi' ? 'RS Gigi & Mulut' : 'RS $kategoriDipilih',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // header info kategori
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(16, 14, 16, 20),
            color: warnaHeader,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kategoriDipilih == 'Gigi' ? 'Gigi & Mulut' : kategoriDipilih,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Menampilkan ${listFiltered.length} rumah sakit di Surabaya',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),

          // list RS-nya
          Expanded(
            child: listFiltered.isEmpty
                ? Center(child: Text('Belum ada data RS untuk kategori ini'))
                : ListView.builder(
                    padding: EdgeInsets.all(14),
                    itemCount: listFiltered.length,
                    itemBuilder: (context, index) {
                      DataRS rs = listFiltered[index];
                      return _kartuRS(context, rs);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // widget kartu untuk tiap RS di list
  // ini yang desainnya gue coba bikin mirip gambar di slide kuliah
  Widget _kartuRS(BuildContext context, DataRS rs) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HalamanDetail(dataRS: rs),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 1)),
          ],
        ),
        child: Row(
          children: [
            // foto RS (di kiri)
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              child: Image.network(
                rs.urlFoto,
                width: 85,
                height: 85,
                fit: BoxFit.cover,
                // loading state
                loadingBuilder: (ctx, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    width: 85,
                    height: 85,
                    color: rs.warnaKat.withOpacity(0.1),
                    child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: rs.warnaKat)),
                  );
                },
                // kalau gambar error, tampil ikon aja
                errorBuilder: (ctx, err, st) => Container(
                  width: 85,
                  height: 85,
                  color: rs.warnaKat.withOpacity(0.1),
                  child: Icon(Icons.local_hospital, color: rs.warnaKat, size: 32),
                ),
              ),
            ),

            // info RS (di kanan foto)
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(12, 10, 8, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // nama RS
                    Text(
                      rs.namaRS,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 3),
                    // spesialisasi (berwarna sesuai kategori)
                    Text(
                      rs.spesialis,
                      style: TextStyle(
                        color: rs.warnaKat,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 5),
                    // deskripsi singkat
                    Text(
                      rs.deskripsi,
                      style: TextStyle(color: Colors.grey[600], fontSize: 11),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),

            // panah kanan
            Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(Icons.arrow_forward_ios, size: 13, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}


// ===================== HALAMAN DETAIL RS =====================
// ini halaman paling detail, nampilin semua info RS
// termasuk foto gede, deskripsi, dan tombol buat buka gmaps/wa/website

class HalamanDetail extends StatelessWidget {
  final DataRS dataRS;

  HalamanDetail({required this.dataRS});

  // fungsi umum buat buka URL di luar app
  // copy paste dari dokumentasi url_launcher, sintaksnya agak ribet
  Future bukaURL(BuildContext context, String url) async {
    Uri uri = Uri.parse(url);
    bool bisa = await canLaunchUrl(uri);
    if (bisa) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // kalau gagal buka, kasih tau usernya
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tidak bisa membuka link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // app bar biasa aja, gue gak pakai SliverAppBar karena belum paham
      appBar: AppBar(
        backgroundColor: dataRS.warnaKat,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          dataRS.namaRS,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---- FOTO RS (ATAS) ----
            // foto gede di atas halaman detail
            Container(
              width: double.infinity,
              height: 220,
              child: Image.network(
                dataRS.urlFoto,
                fit: BoxFit.cover,
                // placeholder warna sambil loading
                loadingBuilder: (ctx, child, prog) {
                  if (prog == null) return child;
                  return Container(
                    color: dataRS.warnaKat.withOpacity(0.15),
                    child: Center(
                      child: CircularProgressIndicator(color: dataRS.warnaKat),
                    ),
                  );
                },
                // fallback kalau foto gagal load
                errorBuilder: (ctx, err, st) => Container(
                  color: dataRS.warnaKat.withOpacity(0.15),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image_not_supported, color: dataRS.warnaKat, size: 48),
                        SizedBox(height: 8),
                        Text('Foto tidak tersedia', style: TextStyle(color: dataRS.warnaKat)),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ---- KONTEN BAWAH FOTO ----
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // nama RS
                  Text(
                    dataRS.namaRS,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),

                  // badge spesialisasi
                  // ini gue bikin manual karena belum tau ada widget chip apa gak
                  // eh ternyata ada Chip widget, tapi udah terlanjur bikin gini
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: dataRS.warnaKat.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      dataRS.spesialis,
                      style: TextStyle(
                        color: dataRS.warnaKat,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 14),

                  // deskripsi RS
                  Text(
                    'Tentang RS',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    dataRS.deskripsi,
                    style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.5),
                  ),
                  SizedBox(height: 16),

                  Divider(),
                  SizedBox(height: 10),

                  // ---- 3 TOMBOL AKSI ----
                  // tombol maps, wa, dan website
                  // gue taruh dalam Row biar sejajar
                  Text(
                    'Hubungi & Kunjungi',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // tombol maps
                      _tombol(
                        context: context,
                        ikon: Icons.map_outlined,
                        label: 'Maps',
                        warna: Colors.blue[700]!,
                        aksi: () => bukaURL(context, dataRS.urlGmaps),
                      ),
                      // tombol wa
                      _tombol(
                        context: context,
                        ikon: Icons.chat_bubble_outline,
                        label: 'WhatsApp',
                        warna: Color(0xFF25D366),
                        aksi: () => bukaURL(context, 'https://wa.me/${dataRS.noWa}'),
                      ),
                      // tombol website
                      _tombol(
                        context: context,
                        ikon: Icons.language,
                        label: 'Website',
                        warna: Colors.deepPurple,
                        aksi: () => bukaURL(context, dataRS.website),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  Divider(),
                  SizedBox(height: 10),

                  // ---- INFO LOKASI ----
                  Text(
                    'Informasi Lokasi',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),

                  // kotak peta palsu yang kalo diklik buka gmaps
                  // gue bikin simple aja karena belum tau cara embed peta beneran
                  InkWell(
                    onTap: () => bukaURL(context, dataRS.urlGmaps),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green.withOpacity(0.3)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.map, color: Colors.green[700], size: 36),
                          SizedBox(height: 8),
                          Text(
                            'Tap untuk buka Google Maps',
                            style: TextStyle(
                              color: Colors.green[700],
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            dataRS.alamat,
                            style: TextStyle(color: Colors.grey, fontSize: 11),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 14),

                  // info alamat, wa, website dalam list
                  _infoItem(Icons.location_on, 'Alamat', dataRS.alamat, Colors.red),
                  _infoItem(Icons.phone, 'WhatsApp', '+${dataRS.noWa}', Colors.green),
                  _infoItem(Icons.language, 'Website', dataRS.website, Colors.blue),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // widget tombol aksi (maps/wa/website)
  // ini gue bikin sendiri, rada bangga hehe
  Widget _tombol({
    required BuildContext context,
    required IconData ikon,
    required String label,
    required Color warna,
    required VoidCallback aksi,
  }) {
    return InkWell(
      onTap: aksi,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 90,
        padding: EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(ikon, color: Colors.white, size: 22),
            SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  // widget baris info (alamat, wa, website)
  Widget _infoItem(IconData ikon, String judul, String nilai, Color warna) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(ikon, color: warna, size: 18),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul, style: TextStyle(fontSize: 10, color: Colors.grey)),
                Text(nilai, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
