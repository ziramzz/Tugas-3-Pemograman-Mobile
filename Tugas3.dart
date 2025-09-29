import 'dart:io';

// List global untuk menyimpan data mahasiswa
// Setiap elemen List adalah Map<String, dynamic> yang mewakili satu mahasiswa
List<Map<String, dynamic>> dataMahasiswa = [];

void main() {
  // 1. Entri Data Mahasiswa Minimal 10
  print("===================================");
  print("  PROGRAM ENTRI & PENCARIAN DATA MAHASISWA (DART)  ");
  print("===================================");

  entriDataMahasiswa(10); // Meminta entri minimal 10 data
  
  // 2. Proses Pencarian Data
  print("\n" + "="*40);
  print("           PROSES PENCARIAN DATA           ");
  print("="*40);

  while (true) {
    stdout.write("\nMasukkan NPM mahasiswa yang dicari (atau ketik 'selesai' untuk keluar): ");
    String? nimInput = stdin.readLineSync()?.trim();

    if (nimInput == null || nimInput.toLowerCase() == 'selesai') {
      break;
    }

    Map<String, dynamic>? hasilCari = cariMahasiswa(nimInput);

    if (hasilCari != null) {
      tampilkanDetailMahasiswa(hasilCari);
    } else {
      print("❌ Maaf, data mahasiswa dengan NIM '$nimInput' tidak ditemukan.");
    }
  }

  print("\nTerima kasih. Program selesai. 👋");
}

/// Fungsi untuk meminta input data mahasiswa sebanyak jumlahEntri
void entriDataMahasiswa(int jumlahEntri) {
  print("\n--- Entri Data Mahasiswa (${jumlahEntri} Data) ---");
  int i = 0;
  while (i < jumlahEntri) {
    print("\nMasukkan data untuk Mahasiswa ke-${i + 1}:");
    
    stdout.write("NPM (Nomor Pokok Mahasiswa): ");
    String? npm = stdin.readLineSync()?.trim();

    // Validasi NIM
    if (npm == null || npm.isEmpty) {
      print("❌ NPM tidak boleh kosong. Silakan ulangi.");
      continue;
    }

    // Cek duplikasi NIM
    if (dataMahasiswa.any((m) => m['npm'] == npm)) {
      print("❌ Error: NPM ini sudah terdaftar. Silakan ulangi.");
      continue;
    }
    
    stdout.write("Nama Lengkap: ");
    String? nama = stdin.readLineSync()?.trim();
    
    stdout.write("Program Studi: ");
    String? prodi = stdin.readLineSync()?.trim();

    // Pastikan Nama dan Prodi tidak kosong
    if (nama == null || nama.isEmpty || prodi == null || prodi.isEmpty) {
      print("❌ Nama dan Program Studi tidak boleh kosong. Silakan ulangi.");
      continue;
    }

    // Buat objek mahasiswa dan tambahkan ke List
    Map<String, dynamic> mahasiswaBaru = {
      'nim': npm,
      'nama': nama,
      'prodi': prodi,
    };
    dataMahasiswa.add(mahasiswaBaru);
    print("✅ Data mahasiswa $npm berhasil ditambahkan!");
    i++; // Lanjut ke data berikutnya
  }
}

/// Fungsi untuk mencari data mahasiswa berdasarkan NIM
/// Mengembalikan Map<String, dynamic> jika ditemukan, atau null jika tidak
Map<String, dynamic>? cariMahasiswa(String nimDicari) {
  // Menggunakan method where untuk mencari elemen yang cocok, lalu firstWhere untuk mengambilnya.
  try {
    // Gunakan .toLowerCase() untuk pencarian case-insensitive jika diperlukan, 
    // tetapi NIM biasanya case-sensitive, jadi kita biarkan saja.
    return dataMahasiswa.firstWhere((mahasiswa) => mahasiswa['nim'] == nimDicari);
  } catch (e) {
    // Jika data tidak ditemukan, firstWhere akan melempar StateError.
    return null;
  }
}

/// Fungsi untuk menampilkan detail data mahasiswa
void tampilkanDetailMahasiswa(Map<String, dynamic> mahasiswa) {
  print("\n==================================");
  print("  DETAIL DATA MAHASISWA DITEMUKAN   ");
  print("==================================");
  print("NPM             : ${mahasiswa['npm']}");
  print("Nama Lengkap    : ${mahasiswa['nama']}");
  print("Program Studi   : ${mahasiswa['prodi']}");
  print("==================================");
}