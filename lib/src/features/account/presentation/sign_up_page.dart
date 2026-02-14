import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

class SignUpPage extends ConsumerStatefulWidget {
  const SignUpPage({super.key});

  @override
  ConsumerState createState() => _SignUpPageState();
}

class _SignUpPageState extends ConsumerState<SignUpPage> {
  final _signupFormKey = GlobalKey<FormBuilderState>();

  final TextEditingController _signupFirstNameController =
      TextEditingController();
  final TextEditingController _signupLastNameController =
  TextEditingController();
  final TextEditingController _signupEmailController = TextEditingController();
  final TextEditingController _signupPhoneNumberController =
  TextEditingController();
  final TextEditingController _signupPasswordController =
      TextEditingController();

  bool _obscureSignupPassword = true;
  bool _agreeSwitch = false;

  @override
  void initState() {
    _signupPasswordController.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  void dispose() {
    _signupFirstNameController.dispose();
    _signupLastNameController.dispose();
    _signupEmailController.dispose();
    _signupPhoneNumberController.dispose();
    _signupPasswordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() => _obscureSignupPassword = !_obscureSignupPassword);
  }

  void _onSignup() {
    final isValid = _signupFormKey.currentState?.saveAndValidate() ?? false;
    if (!isValid) return;

    context.goNamed(RouteNames.additionalSignup.name);
  }

  @override
  Widget build(BuildContext context) {
    final showSignupPassword = _signupPasswordController.text.isNotEmpty;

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
                termTxt: 'Sign Up ',
                termTxtOne: 'for Garbage Out',
                color: paintGreen,
              ),
              gph20,
              FormBuilder(
                key: _signupFormKey,
                child: Column(
                  children: [
                    TxtFormField(
                      controller: _signupFirstNameController,
                      labelTxt: Text('First Name'),
                      name: 'FirstName',
                      leadIcon: Icons.person_outline,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                          errorText: 'First Name is required',
                        ),
                      ]),
                    ),
                    gph20,
                    TxtFormField(
                      controller: _signupLastNameController,
                      labelTxt: Text('Last Name'),
                      name: 'LastName',
                      leadIcon: Icons.person_outline,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                          errorText: 'Last Name is required',
                        ),
                      ]),
                    ),
                    gph20,
                    TxtFormField(
                      controller: _signupEmailController,
                      labelTxt: Text('Email'),
                      name: 'Email',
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
                      controller: _signupPhoneNumberController,
                      labelTxt: const Text('Phone Number'),
                      name: 'PhoneNumber',
                      leadIcon: Icons.phone_outlined,

                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],

                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                          errorText: 'Phone Number is required',
                        ),

                      ]),
                    ),

                    gph20,
                    TxtFormField(
                      controller: _signupPasswordController,
                      labelTxt: Text('Password'),
                      name: 'Password',
                      leadIcon: Icons.password,
                      obscure: _obscureSignupPassword,
                      suffixIcon: IconButton(
                        tooltip: 'Visibility',
                        onPressed: _togglePasswordVisibility,
                        icon: Icon(
                          _obscureSignupPassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: showSignupPassword
                              ? grayGreen
                              : Colors.black26,
                        ),
                      ),
                      validator: FormBuilderValidators.required(
                        errorText: 'Password is required',
                      ),
                    ),
                  ],
                ),
              ),
              gph20,
              Text(
                'Select A Role',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: paintGreen,
                ),
              ),
              gph10,
              Row(children: [SwitchBtn(), gpw10, Text('Household')]),
              gph10,
              Row(children: [SwitchBtn(), gpw10, Text('Business')]),
              gph20,
              Row(
                children: [
                  SwitchBtn(
                    switchValue: _agreeSwitch,
                    onChanged: (bool newValue) {
                      setState(() {
                        _agreeSwitch = newValue;
                      });
                    },
                  ),
                  gpw10,
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'I agree to the terms and conditions',
                          style: TextStyle(
                            color: darkGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TermsText(onTap: () {}),
                      ],
                    ),
                  ),
                ],
              ),
              gph20,
              TxtBtn(
                onPressed: _onSignup,
                addText: 'Sign Up',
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
                onTap: () => context.goNamed(RouteNames.login.name),
                termTxt: 'Already have an account? ',
                termTxtOne: 'Log In',
                color: paintGreen,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
