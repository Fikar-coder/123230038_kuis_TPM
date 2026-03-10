import 'package:flutter/material.dart';
import 'berita.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailBeritaPage extends StatefulWidget {

  final Berita berita;

  DetailBeritaPage({required this.berita});

  @override
  _DetailBeritaPageState createState() => _DetailBeritaPageState();
}

class _DetailBeritaPageState extends State<DetailBeritaPage> {

  bool added = false;

  @override
  Widget build(BuildContext context) {

    final berita = widget.berita;

    return Scaffold(

      appBar: AppBar(title: Text(berita.title)),

      body: SingleChildScrollView(

        padding: EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Image.network(berita.image),

            SizedBox(height: 20),

            Text(
              berita.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text("deskripsi"),
            Text(berita.deskripsi),

            SizedBox(height: 20),

            ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: added ? Colors.blue : Colors.white,
                foregroundColor: added ? Colors.white : Colors.black,
                side: BorderSide(color: Colors.grey),
              ),

              onPressed: (){
                setState(() {
                  added = true;
                });
              },

              child: Text("Tambahkan ke likr"),

            ),
          ],
        ),
      ),
    );
  }
}

