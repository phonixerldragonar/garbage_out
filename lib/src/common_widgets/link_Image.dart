import 'package:flutter/material.dart';

class LinkImage extends StatelessWidget {
  const LinkImage({super.key, this.onTap, required this.image});

  final void Function()? onTap;
  final String image;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Image.asset(image, width: 50,),
    );
  }
}
