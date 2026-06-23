import 'package:flutter/material.dart';

import 'api_service.dart';
import 'rumah_form_page.dart';

class DetailRumahPage extends StatefulWidget {

  final int id;

  const DetailRumahPage({
    super.key,
    required this.id,
  });

  @override
  State<DetailRumahPage> createState() =>
      _DetailRumahPageState();

}

class _DetailRumahPageState
    extends State<DetailRumahPage> {

  Map<String,dynamic>? data;

  bool loading = true;

  @override
  void initState() {

    super.initState();

    loadData();

  }

  Future<void> loadData()
  async {

    setState(() {

      loading = true;

    });

    final result =
        await ApiService()
            .getRumahDetail(
          widget.id,
        );

    if(!mounted)return;

    setState(() {

      data = result;

      loading = false;

    });

  }

  Future<void> deleteData()
  async {

    final confirm =
        await showDialog<bool>(

      context: context,

      builder: (_) {

        return AlertDialog(

          title:
          const Text(
              "Konfirmasi"),

          content:
          const Text(
              "Hapus rumah ini?"),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(
                    context,
                    false);

              },

              child:
              const Text(
                  "Batal"),

            ),

            TextButton(

              onPressed: () {

                Navigator.pop(
                    context,
                    true);

              },

              child:
              const Text(
                  "Hapus"),

            )

          ],

        );

      },

    );

    if(confirm!=true)return;

    bool success =
        await ApiService()
            .deleteRumah(
          widget.id,
        );

    if(success){

      if(!mounted)return;

      Navigator.pop(
          context,
          true);

    }

  }

  Widget buildItem(
      String title,
      dynamic value
      ){

    return Padding(

      padding:
      const EdgeInsets.only(
          bottom: 12),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(

            title,

            style:
            const TextStyle(
              fontWeight:
              FontWeight.bold,
            ),

          ),

          Text(
            value.toString(),
          ),

        ],

      ),

    );

  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
        const Text(
            "Detail Rumah"),

        actions: [

          IconButton(

            icon:
            const Icon(
                Icons.edit),

            onPressed: () async {

              final result =
              await Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) =>
                      RumahFormPage(
                        editData: data,
                      ),

                ),

              );

              if(result==true){

                loadData();

              }

            },

          ),

          IconButton(

            icon:
            const Icon(
                Icons.delete),

            onPressed:
            deleteData,

          )

        ],

      ),

      body:

      loading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : SingleChildScrollView(

        padding:
        const EdgeInsets.all(
            16),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            buildItem(
              "Nama Rumah",
              data!["nama_rumah"],
            ),

            buildItem(
              "Lokasi",
              data!["lokasi"],
            ),

            buildItem(
              "Harga",
              "Rp ${data!["harga"]}",
            ),

            buildItem(
              "Deskripsi",
              data!["deskripsi"],
            ),

            buildItem(
              "Pemilik",
              data!["pemilik"],
            ),

            if(data!["pic_url"] != null)

              Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(

                    "Foto Rumah",

                    style: TextStyle(
                      fontWeight:
                      FontWeight.bold,
                    ),

                  ),

                  const SizedBox(
                      height: 10),

                  Image.network(
                    data!["pic_url"],
                    height: 250,
                  ),

                ],

              ),

          ],

        ),

      ),

    );

  }

}