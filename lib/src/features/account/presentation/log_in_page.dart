import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:garbage_out/l10n/app_localizations.dart';
import 'package:garbage_out/src/common_widgets/app_form_text_field.dart';
import 'package:garbage_out/src/common_widgets/horizontal_or_bar.dart';
import 'package:garbage_out/src/common_widgets/link_Image.dart';
import 'package:garbage_out/src/common_widgets/loading_page.dart';
import 'package:garbage_out/src/common_widgets/switch_btn.dart';
import 'package:garbage_out/src/common_widgets/terms_text.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/features/account/presentation/login_view_model.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/app_text_button.dart';
import '../../../common_widgets/my_alert_box.dart';
import '../domain/login_request.dart';

class LogInPage extends ConsumerStatefulWidget {
  const LogInPage({super.key});

  @override
  ConsumerState createState() => _LogInPageState();
}

class _LogInPageState extends ConsumerState<LogInPage> {
  final _loginFormKey = GlobalKey<FormBuilderState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _rememberSwitch = false;

  @override
  void initState() {
    _passwordController.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _passwordController.dispose();
    _emailController.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() => _obscurePassword = !_obscurePassword);
  }

  void _onLogin() {
    final isValid = _loginFormKey.currentState?.saveAndValidate() ?? false;
    if (!isValid) return;

    ref
        .read(loginViewModelProvider.notifier)
        .submitLoginData(
          LoginRequest(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final showPassword = _passwordController.text.isNotEmpty;
    final loginState = ref.watch(loginViewModelProvider);

    ref.listen(loginViewModelProvider, (previous, next) {
      next.whenOrNull(
        data: (success) {
          if (success == true) {
            context.goNamed(RouteNames.home.name);
          } else {
            showAlertDialog(
              context,
              title: "Login Failed",
              message: "Incorrect email or password",
              onPressed: () => context.pop(),
            );
          }
        },
        error: (err, _) {
          showAlertDialog(
            context,
            title: "Login Failed",
            message: "Invalid email or password",
            onPressed: () => context.pop(),
          );
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.garbageOutOnly,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: paintGreen,
          ),
        ),
        centerTitle: true,
        bottomOpacity: 0.5,
        foregroundColor: paintGreen,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: pdAll20,
              child: Column(
                children: [
                  gph10,
                  Image.asset('assets/images/Rectangle_1.png', width: 150),
                  gph10,
                  TermsTextOne(
                    onTap: () {},
                    termTxt: AppLocalizations.of(context)!.logIn,
                    termTxtOne: AppLocalizations.of(context)!.forGarbageOut,
                    color: paintGreen,
                  ),
                  gph20,
                  FormBuilder(
                    key: _loginFormKey,
                    child: Column(
                      children: [
                        AppFormTextField(
                          controller: _emailController,
                          name: "Email",
                          label: AppLocalizations.of(context)!.email,
                          helperText: "*Required",
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: Icon(CupertinoIcons.mail),
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(
                              errorText: 'Email is required',
                            ),
                            FormBuilderValidators.email(
                              errorText: 'Enter a valid email',
                            ),
                          ]),
                        ),
                        gph20,
                        AppFormTextField(
                          controller: _passwordController,
                          name: "Password",
                          label: AppLocalizations.of(context)!.password,
                          prefixIcon: Icon(CupertinoIcons.lock),
                          helperText: "*Required",
                          obscureText: _obscurePassword,
                          suffixIcon: IconButton(
                            tooltip: _obscurePassword ? 'Visibility Off' : 'Visibility',
                            onPressed: _togglePasswordVisibility,
                            icon: Icon(
                              _obscurePassword
                                  ? CupertinoIcons.eye_slash
                                  : CupertinoIcons.eye,
                              //color: showPassword ? grayGreen : Colors.black26,
                            ),
                          ),
                          validator: FormBuilderValidators.required(
                            errorText: 'Password is required',
                          ),
                        )
                      ],
                    ),
                  ),
                  gph10,
                  Row(
                    children: [
                      SwitchBtn(
                        switchValue: _rememberSwitch,
                        onChanged: (bool newValue) {
                          setState(() {
                            _rememberSwitch = newValue;
                          });
                        },
                      ),
                      Text(
                        AppLocalizations.of(context)!.rememberMe,
                        style: TextStyle(
                          color: paintGreen,
                          //fontWeight: FontWeight.bold,
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TermsText(
                              onTap: () {},
                              termTxt: AppLocalizations.of(
                                context,
                              )!.forgotPassword,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  gph10,
                  gph20,
                  AppTextButton(
                    text: loginState.isLoading
                        ? "Loading..."
                        : AppLocalizations.of(context)!.logIn,
                    onPressed: loginState.isLoading ? null : _onLogin,
                  ),
                  gph20,
                  HorizontalOrBar(),
                  gph10,
                  Center(
                    child: Text(
                      AppLocalizations.of(context)!.continueWith,
                      style: TextStyle(color: paintGreen),
                    ),
                  ),
                  gph10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () =>
                            context.goNamed(RouteNames.gmailLogin.name),
                        child: LinkImage(image: 'assets/images/img_google.png'),
                      ),
                      gpw20,
                      gpw20,
                      InkWell(
                        onTap: () =>
                            context.goNamed(RouteNames.appleLogin.name),
                        child: LinkImage(image: 'assets/images/img_mac.png'),
                      ),
                    ],
                  ),
                  gph20,
                  TermsTextTwo(
                    onTap: () => context.goNamed(RouteNames.signup.name),
                    termTxt: "${AppLocalizations.of(context)!.areYouNewHere} ",
                    termTxtOne: AppLocalizations.of(context)!.signUp,
                    color: paintGreen,
                  ),
                ],
              ),
            ),
            loginState.isLoading
                ? LoadingPage()
                : Container(),
          ],
        ),
      ),
    );
  }
}
