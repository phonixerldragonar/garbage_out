
import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';

import '../../l10n/app_localizations.dart';
import '../constant/color_constant.dart';

class LoadingPage extends StatelessWidget {
  const LoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(padding: pdAll20,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Center(
                  child: Text(
                    AppLocalizations.of(context)!.garbageOutOnly,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: paintGreen,
                    ),
                  ),
                ),
                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/Rectangle_1.png', width: 200),
                    gph20,
                    Text(
                      'Please wait ...',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: paintGreen,
                      ),
                    ),
                    gph20,
                    gph20,
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(darkGreen),
                      ),
                    ),
                  ],
                ))
              ],
            ),
          )
      ),
    );
  }
}
