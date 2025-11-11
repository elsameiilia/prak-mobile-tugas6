# Tugas 6 - Praktikum Pemrograman Mobile

## Identitas
- **Nama**: Elsa Meilia Pusparani
- **NIM**: H1D023092
- **Praktikum**: Praktikum Pemrograman Mobile
- **Shift Awal**: Shift C
- **Shift Akhir**: Shift D

## Screenshot Hasil Aplikasi
![tugas6-1](docs/tugas6.1.png)
![tugas6-2](docs/tugas6.2.png)
![tugas6-3](docs/tugas6.3.png)

## Penjelasan Alur Data

1. **Input Data (FormData)**
   - Pengguna mengisi `Nama`, `NIM`, dan `Tahun Lahir` melalui `TextField`.
   - Nilai input disimpan menggunakan `TextEditingController`.

2. **Tombol Simpan**
   - Saat ditekan, data dibaca dari controller dan dikirim ke halaman `TampilData` menggunakan:
     ```dart
     Navigator.of(context).push(
       MaterialPageRoute(
         builder: (context) => TampilData(
           nama: nama,
           nim: nim,
           tahunLahir: tahunLahir,
         ),
       ),
     );
     ```

3. **Tampil Data**
   - `TampilData` menerima parameter dari konstruktor dan menampilkan teks:
     ```
     Nama saya [nama], NIM [nim], dan umur saya adalah [umur] tahun.
     ```
   - Umur dihitung dari `DateTime.now().year - tahunLahir`.

## 📂 File Utama
- `form_data.dart` → Input data.
- `tampil_data.dart` → Menampilkan hasil input.