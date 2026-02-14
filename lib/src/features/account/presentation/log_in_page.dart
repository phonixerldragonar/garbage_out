import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:garbage_out/src/common_widgets/horizontal_or_bar.dart';
import 'package:garbage_out/src/common_widgets/link_Image.dart';
import 'package:garbage_out/src/common_widgets/switch_btn.dart';
import 'package:garbage_out/src/common_widgets/terms_text.dart';
import 'package:garbage_out/src/common_widgets/txt_btn.dart';
import 'package:garbage_out/src/common_widgets/txt_form_field.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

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

    context.goNamed(RouteNames.home.name);
  }

  @override
  Widget build(BuildContext context) {
    final showPassword = _passwordController.text.isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: pdAll20,
          child: Column(
            children: [
              Center(
                child: Text(
                  'Garbage Out',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: paintGreen,
                  ),
                ),
              ),
              gph10,
              Image.asset('assets/images/Rectangle_1.png', width: 150),
              gph10,
              TermsTextOne(
                onTap: () {},
                termTxt: 'Log In ',
                termTxtOne: 'for Garbage Out',
                color: paintGreen,
              ),
              gph20,
              FormBuilder(
                key: _loginFormKey,
                child: Column(
                  children: [
                    TxtFormField(
                      controller: _emailController,
                      labelTxt: Text('Email'),
                      name: 'Email',
                      keyboardType: TextInputType.emailAddress,
                      leadIcon: Icons.email_outlined,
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
                    TxtFormField(
                      controller: _passwordController,
                      labelTxt: Text('Password'),
                      name: 'Password',
                      leadIcon: Icons.password,
                      obscure: _obscurePassword,
                      suffixIcon: IconButton(
                        tooltip: 'Visibility',
                        onPressed: _togglePasswordVisibility,
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: showPassword ? grayGreen : Colors.black26,
                        ),
                      ),
                      validator: FormBuilderValidators.required(
                        errorText: 'Password is required',
                      ),
                    ),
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
                    'Remember me',
                    style: TextStyle(
                      color: paintGreen,
                      //fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TermsText(onTap: () {}, termTxt: 'Forget Password?'),
                      ],
                    ),
                  ),
                ],
              ),
              gph10,
              TxtBtn(
                onPressed: _onLogin,
                addText: 'Log In',
                backgroundColor: lightGrey,
                borderColor: lightGrey,
                txtColor: paintGreen,
                withIcon: false,
              ),
              gph20,
              HorizontalOrBar(),
              gph10,
              Center(
                child: Text(
                  'Continue with ...',
                  style: TextStyle(color: paintGreen),
                ),
              ),
              gph10,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () => context.goNamed(RouteNames.gmailLogin.name),
                    child: LinkImage(image: 'assets/images/img_google.png'),
                  ),
                  gpw20,
                  gpw20,
                  InkWell(
                    onTap: () => context.goNamed(RouteNames.appleLogin.name),
                    child: LinkImage(image: 'assets/images/img_mac.png'),
                  ),
                ],
              ),
              gph20,
              TermsTextTwo(
                onTap: () => context.goNamed(RouteNames.signup.name),
                termTxt: 'Are new here? ',
                termTxtOne: 'Sign Up',
                color: paintGreen,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
