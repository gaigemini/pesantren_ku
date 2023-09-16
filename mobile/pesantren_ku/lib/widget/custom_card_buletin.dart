import 'package:flutter/material.dart';

class CartMainPage extends StatelessWidget {
  final String imageUrl;
  final String des;
  final String price;
  final Function() onPressed;

  const CartMainPage({
    super.key,
    required this.imageUrl,
    required this.des,
    required this.price,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      height: 180,
      decoration: const BoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          GestureDetector(
            onTap: onPressed,
            child: Container(
              width: 230,
              height: 130,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    imageUrl,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            des,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          Text(
            price,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w300,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
        ],
      ),
    );
  }
}
