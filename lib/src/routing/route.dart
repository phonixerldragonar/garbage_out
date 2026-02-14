import 'package:flutter/material.dart';
import 'package:garbage_out/src/features/account/presentation/additional_sign_up_info_page.dart';
import 'package:garbage_out/src/features/account/presentation/apple_login.dart';
import 'package:garbage_out/src/features/account/presentation/gmail_login.dart';
import 'package:garbage_out/src/features/account/presentation/log_in_page.dart';
import 'package:garbage_out/src/features/account/presentation/sign_up_page.dart';
import 'package:garbage_out/src/features/bins/presentation/bins_page.dart';
import 'package:garbage_out/src/features/home/presentation/home_page.dart';
import 'package:garbage_out/src/features/home/presentation/support_page.dart';
import 'package:garbage_out/src/features/introduction/presentation/introduction_page.dart';
import 'package:garbage_out/src/features/navigation/presentation/navigation_page.dart';
import 'package:garbage_out/src/features/payment/presentation/paymentType.dart';
import 'package:garbage_out/src/features/payment/presentation/payment_detail_page.dart';
import 'package:garbage_out/src/features/payment/presentation/payment_page.dart';
import 'package:garbage_out/src/features/pickups/presentation/my_pickup_page.dart';
import 'package:garbage_out/src/features/pickups/presentation/pickups_page.dart';
import 'package:garbage_out/src/features/profile/presentation/profile_page.dart';
import 'package:garbage_out/src/features/reward/presentation/reward_page.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'route.g.dart';

@Riverpod()
GoRouter route(ref) {
  return GoRouter(
    debugLogDiagnostics: true,
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: RouteNames.intro.name,
        pageBuilder: (context, state) =>
            MaterialPage(child: IntroductionPage()),
        routes: [
          GoRoute(
            path: '/login',
            name: RouteNames.login.name,
            pageBuilder: (context, state) => MaterialPage(child: LogInPage()),
            routes: [
              GoRoute(
                path: 'gmailLogin',
                name: RouteNames.gmailLogin.name,
                pageBuilder: (context, state) =>
                    MaterialPage(child: GmailLogin()),
              ),
              GoRoute(
                path: 'appleLogin',
                name: RouteNames.appleLogin.name,
                pageBuilder: (context, state) =>
                    MaterialPage(child: AppleLogin()),
              ),
            ],
          ),
          GoRoute(
            path: '/signup',
            name: RouteNames.signup.name,
            pageBuilder: (context, state) => MaterialPage(child: SignUpPage()),
            routes: [
              GoRoute(
                path: 'additionalSignup',
                name: RouteNames.additionalSignup.name,
                pageBuilder: (context, state) =>
                    MaterialPage(child: AdditionalSignUpInfoPage()),
                routes: [],
              ),
            ],
          ),
          GoRoute(
            path: '/myPickups',
            name: RouteNames.myPickups.name,
            pageBuilder: (context, state) =>
                MaterialPage(child: MyPickupPage()),
          ),
          GoRoute(
            path: '/payment',
            name: RouteNames.payment.name,
            pageBuilder: (context, state) => MaterialPage(child: PaymentPage()),
            routes: [
              GoRoute(
                path: 'paymentDetails',
                name: RouteNames.paymentDetails.name,
                pageBuilder: (context, state) {
                  final PaymentType payment = state.extra as PaymentType;
                  return MaterialPage(
                    child: PaymentDetailPage(payment: payment),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: '/profile',
            name: RouteNames.profile.name,
            pageBuilder: (context, state) => MaterialPage(child: ProfilePage()),
          ),
          GoRoute(
            path: '/support',
            name: RouteNames.support.name,
            pageBuilder: (context, state) => MaterialPage(child: SupportPage()),
          ),
          StatefulShellRoute.indexedStack(
            builder: (context, state, navigationShell) =>
                NavigationPage(navigationShell: navigationShell),
            branches: [
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: '/home',
                    name: RouteNames.home.name,
                    pageBuilder: (context, state) =>
                        MaterialPage(child: HomePage()),
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: '/pickups',
                    name: RouteNames.pickups.name,
                    pageBuilder: (context, state) =>
                        MaterialPage(child: PickupsPage()),
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: '/bins',
                    name: RouteNames.bins.name,
                    pageBuilder: (context, state) =>
                        MaterialPage(child: BinsPage()),
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: '/rewards',
                    name: RouteNames.rewards.name,
                    pageBuilder: (context, state) =>
                        MaterialPage(child: RewardPage()),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
