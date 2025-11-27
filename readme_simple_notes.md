# Latihan Simple Notes 

## Todo 

Nama Aplikasi: SimpleNotes Fitur:

Menampilkan daftar catatan (Read).

Menambah catatan baru (Create).

Menghapus catatan (Delete). (Update dilewati agar fit dalam 1 jam, namun logic-nya mirip dengan Create).

1. Persiapan (pubspec.yaml)
Tambahkan dependency berikut:
```YAML
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0 # Cek versi terbaru
  path: ^1.9.0
```

atau jalankan : 

flutter pub add sqflite 

flutter pub add path

### model.dart 
membuat model pada folder models dgn nama file note.dart 

### database_helper 
membuat database helper bertujuan utilitas dalam penggunaan database 
dengan nama database_helper.dart 

database helper di deisgn dengan singleton pattern 

Singleton adalah pola desain (design pattern) yang memastikan:
- Hanya ada 1 instance (1 objek saja) dari class.
- Objek itu bisa diakses dari mana saja dalam aplikasi.
- Cocok untuk resource yang harus tunggal, seperti:
    - Database connection (SQLite)
    - API client
    - Logging
    - Cache
    - SharedPreferences

why databasehelper harus singleton ( Menghindari error , penggunaan banyak memory)


### toMap (Packing / Membungkus)
"Teman-teman, saat kita mau Save data ke database, kita tidak bisa langsung melempar Object Note ke dalam SQLite. SQLite akan menolak karena dia tidak mengerti struktur Class Dart. Kita harus melakukan Packing."

- Tindakan: Kita ambil Meja (Object), kita copot kakinya, copot alasnya.

- Proses:
    - Kaki meja kita masukkan ke kotak berlabel "kaki".
    - Alas meja kita masukkan ke kotak berlabel "alas".

- Hasil: Sekarang kita punya Satu Kardus (Map) yang berisi komponen meja.

- Tujuan: Kardus ini sekarang bentuknya standar, sehingga bisa masuk dan disimpan rapi di Rak Gudang (Database).

``` dart 
// Kita mengubah Meja (Object) menjadi Kardus (Map)
Map<String, dynamic> toMap() {
  return {
    'title': title,     // Label 'title' diisi data judul asli
    'content': content, // Label 'content' diisi data konten asli
  };
}
```
### fromMap (Unpacking / Merakit Ulang)
"pada sekarang saat kita mau menampilkan data di layar (Read), kita ambil datanya dari Database. Tapi ingat, yang keluar dari database itu bentuknya masih Kardus (Map), bukan Meja."

- Masalah: Aplikasi (Flutter UI) tidak bisa menampilkan "Kardus". UI butuh "Meja" yang utuh untuk ditampilkan.

- Tindakan: Kita ambil Kardus dari Gudang, kita bongkar isinya.

- Proses:
    - Kita cari barang di dalam kardus yang labelnya "title", lalu kita pasang sebagai Judul.
    - Kita cari barang yang labelnya "content", lalu kita pasang sebagai Isi.

- Hasil: Barang tersebut kembali menjadi Meja Kerja (Object Note) yang utuh dan siap dipakai oleh aplikasi.

```
// Kita mengubah Kardus (Map) kembali menjadi Meja (Object)
factory Note.fromMap(Map<String, dynamic> json) {
  return Note(
    id: json['id'],           // Ambil isi dari label 'id'
    title: json['title'],     // Ambil isi dari label 'title'
    content: json['content'], // Ambil isi dari label 'content'
  );
}
```


Arah,Istilah Coding,Analogi,Method 

Kirim Data (App → DB), Serialization, Packing: Barang → Masuk Kardus,toMap()
Ambil Data (DB → App), Deserialization, Unpacking: Buka Kardus → Jadi Barang,fromMap()


