import 'package:flutter/material.dart';
import 'package:h1d023092_tugas6/ui/tampil_data.dart';

class FormData extends StatefulWidget {
  const FormData({Key? key}) : super(key: key);
  @override
  _FormDataState createState() => _FormDataState();
}

class _FormDataState extends State<FormData> {
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _tahunLahirController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Data'),
      ),
      body: Container(
        margin: EdgeInsets.all(10),
        child: Column(
          children: [
            _textboxNama(),
            _textboxNim(),
            _textboxTahunLahir(),
            const SizedBox(height: 20),
            _tombolSimpan(),
          ],
        )
      ),
    );
  }

  _textboxNama() {
    return TextField(
      controller: _namaController,
      decoration: const InputDecoration(
        labelText: 'Nama',
      ),
    );
  }

  _textboxNim() {
    return TextField(
      controller: _nimController,
      decoration: const InputDecoration(
        labelText: 'NIM',
      ),
    );
  }

  _textboxTahunLahir() {
    return TextField(
      controller: _tahunLahirController,
      decoration: const InputDecoration(
        labelText: 'Tahun Lahir',
      ),
    );
  }

  _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        String nama = _namaController.text;
        String nim = _nimController.text;
        int tahunLahir = int.parse(_tahunLahirController.text);
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => TampilData(
              nama: nama,
              nim: nim,
              tahunLahir: tahunLahir,
            ),
          ),
        );
      },
      child: const Text('Simpan'),
    );
  }
}