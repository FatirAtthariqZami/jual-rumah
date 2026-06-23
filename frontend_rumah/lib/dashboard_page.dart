import 'package:flutter/material.dart';
import 'chatbot_page.dart';
import 'api_service.dart';
import 'detail_rumah_page.dart';
import 'login_page.dart';
import 'rumah_form_page.dart';

class DashboardPage extends StatefulWidget {

  const DashboardPage({
    super.key,
  });

  @override
  State<DashboardPage> createState() =>
      _DashboardPageState();

}

class _DashboardPageState
    extends State<DashboardPage> {

  String nama = "";

  int totalRumah = 0;

  int totalUser = 0;

  List rumah = [];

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

    final profile =
        await ApiService()
            .getProfile();

    final dashboard =
        await ApiService()
            .getDashboard();

    final rumahData =
        await ApiService()
            .getRumah();

    if(!mounted)return;

    setState(() {

      nama =
          profile?["nama"] ?? "";

      totalRumah =
          dashboard?["total_rumah"] ?? 0;

      totalUser =
          dashboard?["total_user"] ?? 0;

      rumah =
          rumahData;

      loading = false;

    });

  }

  Widget statCard(
      String title,
      int value
      ){

    return Expanded(

      child: Card(

        child: Padding(

          padding:
          const EdgeInsets.all(
              16),

          child: Column(

            children: [

              Text(

                value.toString(),

                style:
                const TextStyle(

                  fontSize: 24,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),

              const SizedBox(
                  height: 5),

              Text(title)

            ],

          ),

        ),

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
            "Jual Rumah"),

        actions: [

          IconButton(

            onPressed:
            loadData,

            icon:
            const Icon(
                Icons.refresh),

          ),

          IconButton(

            onPressed: () async {

              await ApiService()
                  .logout();

              if(!mounted)return;

              Navigator.pushAndRemoveUntil(

                context,

                MaterialPageRoute(
                  builder: (_) =>
                  const LoginPage(),
                ),

                    (route) => false,

              );

            },

            icon:
            const Icon(
                Icons.logout),

          )

        ],

      ),

      body:

      loading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : Padding(

        padding:
        const EdgeInsets.all(
            12),

        child: Column(

          children: [

            Align(

              alignment:
              Alignment.centerLeft,

              child: Text(

                "Selamat Datang, $nama",

                style:
                const TextStyle(

                  fontSize: 22,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),

            ),

            const SizedBox(
                height: 15),

            Row(

              children: [

                statCard(
                    "Total Rumah",
                    totalRumah),

                statCard(
                    "Total User",
                    totalUser),

              ],

            ),

            const SizedBox(
                height: 15),

            const Align(

              alignment:
              Alignment.centerLeft,

              child: Text(

                "Daftar Rumah",

                style:
                TextStyle(

                  fontSize: 20,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),

            ),

            const SizedBox(
                height: 10),

            Expanded(

              child:
              ListView.builder(

                itemCount:
                rumah.length,

                itemBuilder:
                    (context,index){

                  final item =
                  rumah[index];

                  return Card(

                    child:
                    ListTile(

                      onTap: () async {

                        await Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) =>
                                DetailRumahPage(
                                  id:
                                  item["id"],
                                ),

                          ),

                        );

                        loadData();

                      },

                      title:
                      Text(
                        item["nama_rumah"]
                            ?? "",
                      ),

                      subtitle:
                      Column(

                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [

                          Text(
                            item["lokasi"]
                                ?? "",
                          ),

                          Text(
                            "Rp ${item["harga"]}",
                          ),

                          Text(
                            "Pemilik: ${item["pemilik"]}",
                          ),

                        ],

                      ),

                      trailing:
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                      ),

                    ),

                  );

                },

              ),

            )

          ],

        ),

      ),

      floatingActionButton:

      Column(

        mainAxisSize:
        MainAxisSize.min,

        children: [

          FloatingActionButton(

            heroTag:
            "chatbot",

            backgroundColor:
            Colors.green,

            child:
            const Icon(
              Icons.chat,
            ),

            onPressed: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) =>
                  const ChatBotPage(),

                ),

              );

            },

          ),

          const SizedBox(
              height: 10),

          FloatingActionButton(

            heroTag:
            "tambah",

            child:
            const Icon(
                Icons.add),

            onPressed: () async {

              final result =
              await Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) =>
                  const RumahFormPage(),

                ),

              );

              if(result==true){

                loadData();

              }

            },

          ),

        ],

      ),

    );

  }

}