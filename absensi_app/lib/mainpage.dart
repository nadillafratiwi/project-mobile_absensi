import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MainPage extends StatefulWidget {
  final String username;

  const MainPage({super.key, required this.username});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  final url = Uri.parse(
      "http://10.238.111.14/app_absensi_api/catatan_absensi.php");

  //GET DATA 
  Future<List<dynamic>> getData() async {
    try {
      final res = await http.get(url);

      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      } else {
        throw Exception("Server error");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  // REFRESH 
  void refreshData() {
    setState(() {});
  }

  // FORM 
  void showForm() {

    TextEditingController ket = TextEditingController();
    String status = "Hadir";

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const Text(
                    "Tambah Absensi",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: ket,
                    decoration: const InputDecoration(
                      labelText: "Keterangan",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 15),

                  DropdownButtonFormField(
                    value: status,
                    items: ["Hadir", "Izin", "Alpha"]
                        .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ))
                        .toList(),
                    onChanged: (val) {
                      setModalState(() {
                        status = val!;
                      });
                    },
                    decoration: const InputDecoration(
                      labelText: "Status",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () async {

                      await http.post(
                        url,
                        headers: {"Content-Type": "application/json"},
                        body: jsonEncode({
                          "username": widget.username,
                          "status": status,
                          "keterangan": ket.text,
                        }),
                      );

                      Navigator.pop(context);

                      // refresh data
                      setState(() {});
                    },
                    child: const Text("Simpan"),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  // UI COLOR 
  Color getColor(String status) {
    if (status == "Hadir") return Colors.green;
    if (status == "Izin") return Colors.orange;
    return Colors.red;
  }

  Icon getIcon(String status) {
    if (status == "Hadir") return const Icon(Icons.check_circle);
    if (status == "Izin") return const Icon(Icons.watch_later);
    return const Icon(Icons.cancel);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFFF4F7FF),

      appBar: AppBar(
        title: const Text("Absensi Mahasiswa"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),

      body: FutureBuilder<List<dynamic>>(
        future: getData(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada data"));
          }

          final data = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: data.length,
            itemBuilder: (context, i) {

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                    )
                  ],
                ),
                child: Row(
                  children: [

                    CircleAvatar(
                      backgroundColor: getColor(data[i]['status']),
                      child: getIcon(data[i]['status']),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data[i]['status'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(data[i]['keterangan']),
                          Text(
                              data[i]['tanggal'],
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                               ),
                          ),
                        ],
                      ),
                    ),

                    Text(
                      data[i]['username'],
                      style: const TextStyle(color: Colors.grey),
                    )
                  ],
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: showForm,
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add),
      ),
    );
  }
}