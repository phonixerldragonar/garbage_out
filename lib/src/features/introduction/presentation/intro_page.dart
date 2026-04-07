import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../common_widgets/app_text_button.dart';
import '../../../common_widgets/overlay_color_background.dart';
import '../../../routing/route_names.dart';
import 'background_image.dart';
import 'language_menu_button.dart';
import 'locale_view_model.dart';


class IntroPage extends ConsumerStatefulWidget {
  const IntroPage({super.key});

  @override
  ConsumerState createState() => _IntroPageState();
}

class _IntroPageState extends ConsumerState<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          BackgroundImage(image: "assets/images/trash_man.jpg"),
          OverlayColorBackground(),
          OverlayColorBackground(),
          IntroBody(),
        ],
      ),
    );
  }
}


class IntroBody extends ConsumerStatefulWidget {
  const IntroBody({super.key});

  @override
  ConsumerState createState() => _IntroBodyState();
}

class _IntroBodyState extends ConsumerState<IntroBody> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3), // start slightly lower
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward(); // start animation when page loads
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final currentLocale = ref.watch(localeProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: LanguageMenuButton(
                            currentLocale: currentLocale,
                            onSelected: (value) {
                              ref.read(localeProvider.notifier).changeLocale(value);
                            },
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Garbage Out",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 10),
                        Image.asset("assets/images/Rectangle_1.png", width: 150),
                      ],
                    ),
                  ),

                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "The Earth is what we all have in common",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Small acts, when multiplied by millions of people, can transform the world",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                ],
              ),
            ),
            AppTextButton(
                text: AppLocalizations.of(context)!.getStarted,
                onPressed:() => context.goNamed(RouteNames.signup.name),
            ),
          ],
        ),
      ),
    );
  }
}

