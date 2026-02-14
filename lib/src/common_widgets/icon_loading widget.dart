import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';

class IconLoadingWidget extends StatelessWidget {
  const IconLoadingWidget({super.key, this.size = 70.0});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.black.withAlpha(80)),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: size,
              height: size,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: size + 50,
                    height: size + 50,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  Image.asset('assets/logos/logo.png', color: Colors.white),
                ],
              ),
            ),
            gph10,
            Text('Please wait...', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
