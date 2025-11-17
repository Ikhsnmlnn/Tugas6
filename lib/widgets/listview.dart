import 'package:flutter/material.dart';
import 'package:pertemuan6/models/mobil.dart';
import 'package:pertemuan6/screens/detailpage.dart';

Widget buildListView() {
  Mobil bebas = Mobil();
  return ListView.builder(
    itemCount: bebas.datamobil.length,
    itemBuilder: (context, index) {
      final tampung = bebas.datamobil[index];
      return Card(
        margin: const EdgeInsets.all(6),
        elevation: 3,
        child: ListTile(
          contentPadding: const EdgeInsets.all(8),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 80,
              height: 100,
              child: Image.network(
                tampung['poster']!,
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text(
            tampung['judul']!,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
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
        ),
      );
    },
  );
}
