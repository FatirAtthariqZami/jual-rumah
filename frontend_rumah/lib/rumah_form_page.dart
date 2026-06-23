import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'api_service.dart';

class RumahFormPage extends StatefulWidget {

  final Map<String,dynamic>? editData;

  const RumahFormPage({
    super.key,
    this.editData,
  });

  @override
  State<RumahFormPage> createState() =>
      _RumahFormPageState();

}

class _RumahFormPageState
    extends State<RumahFormPage> {

  final namaRumahController =
      TextEditingController();

  final lokasiController =
      TextEditingController();

  final hargaController =
      TextEditingController();

  final deskripsiController =
      TextEditingController();

  File? image;

  bool loading = false;

  bool get isEdit =>
      widget.editData != null;

  @override
  void initState() {

    super.initState();

    if(isEdit){

      namaRumahController.text =
          widget.editData![
          "nama_rumah"
          ] ?? "";

      lokasiController.text =
          widget.editData![
          "lokasi"
          ] ?? "";

      hargaController.text =
          widget.editData![
          "harga"
          ].toString();

      deskripsiController.text =
          widget.editData![
          "deskripsi"
          ] ?? "";

    }

  }

  Future<void> pickImage()
  async {

    final picker =
        ImagePicker();

    final picked =
        await picker.pickImage(
      source:
      ImageSource.camera,
      imageQuality: 100,
    );

    if(picked!=null){

      setState(() {

        image =
            File(
                picked.path);

      });

    }

  }

  Future<void> saveData()
  async {

    setState(() {

      loading = true;

    });

    bool success;

    if(isEdit){

      success =
          await ApiService()
              .updateRumah(

            id:
            widget.editData!["id"],

            namaRumah:
            namaRumahController.text,

            lokasi:
            lokasiController.text,

            harga:
            hargaController.text,

            deskripsi:
            deskripsiController.text,

            foto:
            image,

          );

    }else{

      success =
          await ApiService()
              .saveRumah(

            namaRumah:
            namaRumahController.text,

            lokasi:
            lokasiController.text,

            harga:
            hargaController.text,

            deskripsi:
            deskripsiController.text,

            foto:
            image,

          );

    }

    setState(() {

      loading = false;

    });

    if(success){

      if(!mounted)return;

      Navigator.pop(
          context,
          true);

    }else{

      ScaffoldMessenger.of(
          context)
          .showSnackBar(

        SnackBar(

          content: Text(

            isEdit
                ? "Gagal update rumah"
                : "Gagal simpan rumah",

          ),

        ),

      );

    }

  }

  Widget field(

      TextEditingController controller,

      String label,

      {

        TextInputType?
        keyboardType,

      }

      ){

    return Padding(

      padding:
      const EdgeInsets.only(
          bottom: 12),

      child: TextField(

        controller:
        controller,

        keyboardType:
        keyboardType,

        decoration:
        InputDecoration(

          labelText:
          label,

          border:
          const OutlineInputBorder(),

        ),

      ),

    );

  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: Text(

          isEdit
              ? "Edit Rumah"
              : "Tambah Rumah",

        ),

      ),

      body: SingleChildScrollView(

        padding:
        const EdgeInsets.all(
            16),

        child: Column(

          children: [

            field(
              namaRumahController,
              "Nama Rumah",
            ),

            field(
              lokasiController,
              "Lokasi",
            ),

            field(
              hargaController,
              "Harga",
              keyboardType:
              TextInputType.number,
            ),

            field(
              deskripsiController,
              "Deskripsi",
            ),

            const SizedBox(
                height: 10),

            ElevatedButton.icon(

              onPressed:
              pickImage,

              icon:
              const Icon(
                  Icons.camera_alt),

              label:
              const Text(
                  "Ambil Foto"),

            ),

            const SizedBox(
                height: 10),

            if(image!=null)

              Image.file(

                image!,

                height: 220,

              ),

            const SizedBox(
                height: 20),

            SizedBox(

              width:
              double.infinity,

              child:
              ElevatedButton(

                onPressed:
                loading
                    ? null
                    : saveData,

                child: Text(

                  isEdit
                      ? "UPDATE"
                      : "SIMPAN",

                ),

              ),

            )

          ],

        ),

      ),

    );

  }

}