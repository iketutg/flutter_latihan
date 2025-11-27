import 'package:flutter/material.dart';
import 'package:flutter_latihan/elements/buy_botton.dart';
import 'package:flutter_latihan/elements/favourite_button.dart';
import 'package:flutter_latihan/theme/app_colors.dart';

class ButtonsBar extends StatelessWidget {
  final String buyButtonText;
  final Function() onBuyButtonTapped;
  final Function() onFavouriteButtonTapped;

  const ButtonsBar({
    super.key,
    required this.buyButtonText,
    required this.onBuyButtonTapped,
    required this.onFavouriteButtonTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 8, bottom: 32),
        child: Row(
          children: [
            FavouriteButton(onTap: onFavouriteButtonTapped),
            Expanded(
              child: BuyButton(buttonText: buyButtonText, onTap: onBuyButtonTapped),
            ),
          ],
        ),
      ),
    );
  }
}
