import 'package:flutter/material.dart';
import 'package:pertemuan6/models/mobil.dart';
import 'package:pertemuan6/screens/detailpage.dart';

Widget buildGridview() {
  Mobil bebas = Mobil();
  return GridView.builder(
    itemCount: bebas.datamobil.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
    ),
    itemBuilder: (context, index) {
      final tampung = bebas.datamobil[index];
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(
                judul: tampung['judul']!,
                poster: tampung['poster']!,
                deskripsi: tampung['deskripsi']!,
              ),
            ),
          );
        },
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: Image.network(
                    tampung['poster']!,
                    fit: BoxFit.cover,
                  ),
                  ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  tampung['judul']!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold),               
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
