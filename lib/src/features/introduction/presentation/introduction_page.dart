import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/l10n/app_localizations.dart';
import 'package:garbage_out/src/common_widgets/txt_btn.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

class IntroductionPage extends ConsumerStatefulWidget {
  const IntroductionPage({super.key});

  @override
  ConsumerState createState() => _IntroductionPageState();
}

class _IntroductionPageState extends ConsumerState<IntroductionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/images/garbage_man.jpg'), fit: BoxFit.cover)
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withAlpha(90)
          ),
          child: Container(
            padding: pdAll20,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Colors.black.withAlpha(90) ,Colors.transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.center
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/Rectangle_2.png',
                          width: 150,
                        ),
                        gph10,
                        Image.asset(
                          'assets/images/GARBAGE OUT....png',
                          width: 200,

                        ),
                        // Localization in play
                        gph10,
                        Text(AppLocalizations.of(context)!.helloWorld)
                      ],
                    ),
                  ),
                  TxtBtn(
                    onPressed: () => context.goNamed(RouteNames.signup.name),
                    addText: 'Get Started',
                    icon: Icons.arrow_forward_rounded,
                    borderColor: paintGreen,
                    backgroundColor: paintGreen,
                    txtColor: Colors.white,
                    iconColor: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
