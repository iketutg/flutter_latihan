import 'package:flutter/material.dart';

class MySegitigaClippath extends StatelessWidget {
  const MySegitigaClippath({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ClipPath(
          clipper: TriangleClipper(),
          child: Container(
            width: 200,
            height: 200,
            color: Colors.blue,
            child: const Center(
              child: Text(
                "ClipPath\nTriangle",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(size.width, 0); // titik kanan atas
    path.lineTo(size.width / 2, size.height); // titik tengah bawah
    path.close(); // menutup path jadi segitiga
    return path;
  }

  //menentukan apakah clip harus di-render ulang ketika widget berubah.
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
