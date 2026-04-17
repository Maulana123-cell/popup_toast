import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Pertemuan 4"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 🔵 BUTTON SUBMIT
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText(
                    "Apakah kamu ingin menambahkan data",
                  ),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      title: const Text("Berhasil menambahkan data!"),
                    ).show(context);
                    Navigator.pop(context);
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Submit",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // 🔴 BUTTON DELETE
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText(
                    "Apakah kamu ingin menghapus data",
                  ),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      title: const Text("Berhasil menghapus data!"),
                    ).show(context);
                    Navigator.pop(context);
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Delete",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ⚪ BUTTON SHOW DIALOG
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("AlertDialog"),
                    content: const Text("Ini AlertDialog"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Show Dialog",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}