import 'package:flutter/material.dart';
import 'package:flutter_latihan/elements/buttons_bar.dart';
import 'package:flutter_latihan/elements/curve_corner_container.dart';
import 'package:flutter_latihan/elements/description_content.dart';

class DesignDetailCatalog extends StatelessWidget {
  const DesignDetailCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(6),
        child: Stack(
          children: [
            // layer 1 (paling bawah)
            // mengisi seluruh area stack dari kiri ke kanan bawah
            // container ini akan memenuhi ruangn
            Positioned.fill(
              child: ClipRRect(
                //bedanya langsung
                borderRadius: BorderRadius.all(Radius.circular(40)),
                child: Transform.translate(
                  offset: Offset(0, 100),
                  child: Transform.scale(
                    scale: 2.2,
                    child: Image.asset("assets/images/photo-1.jpg", alignment: Alignment.topCenter),
                  ),
                ),
              ),
            ),

            //layer 2 diatas layer 1
            // posisi default behaviour stack posisi awal (top-left)
            //karena menumpuk maka akan menutupi container atas
            //Container(height: 300, width: double.infinity, color: Colors.purple),
            Align(
              alignment: Alignment.bottomCenter,
              // child: CurvedCornerContainer(
              //   child: DescriptionContent(
              //     productTitle: 'Plain Sweatshirt',
              //     brand: 'Tamara B.',
              //     description:
              //         'Our products are made using sustainable fibers and processes that reduce environmental impact.',
              //   ),
              // ),
              child: ClipPath(
                clipper: FancyClipPath(),
                child: Container(
                  constraints: BoxConstraints(minHeight: 160, maxHeight: 200),
                  color: Colors.white,
                  child: DescriptionContent(
                    productTitle: "Kacamata Cangih",
                    brand: "Kaca Nako.",
                    description:
                        "Produk kami memberikan kualitas yang bagus juga memberikan garansi 1 tahun.",
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: ButtonsBar(
        buyButtonText: 'Buy for Rp.1,000,000.00',
        onFavouriteButtonTapped: () => {},
        onBuyButtonTapped: () => {},
      ),
    );
  }
}
