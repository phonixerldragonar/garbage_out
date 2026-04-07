import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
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
                      valueColor: AlwaysStoppedAnimation<Color>(darkGreen),
                    ),
                  ),
                  Image.asset('assets/images/trash_man.png', color: paintGreen, width: 40, height: 40,),
                ],
              ),
            ),
            gph10,
            Text('Please wait...', style: TextStyle(color: darkGreen, fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
