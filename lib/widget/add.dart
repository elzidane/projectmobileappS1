import 'package:flutter/material.dart';

class Addlagu {
  showFullModal(context, Widget child) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "Label",
      transitionDuration: Duration(milliseconds: 500),

      pageBuilder: (_, __, ___) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            centerTitle: true,
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.close, color: Colors.black),
            ),
            title: Text(
              'Tambah Playlist Lagu',
              style: TextStyle(
                fontFamily: 'Poppins',
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
          body: Container(
            padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: child,
          ),
        );
      },
    );
  }
}
