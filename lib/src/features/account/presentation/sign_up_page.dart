import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:garbage_out/l10n/app_localizations.dart';
import 'package:garbage_out/src/common_widgets/app_form_drop_down_field.dart';
import 'package:garbage_out/src/common_widgets/horizontal_or_bar.dart';
import 'package:garbage_out/src/common_widgets/link_Image.dart';
import 'package:garbage_out/src/common_widgets/switch_btn.dart';
import 'package:garbage_out/src/common_widgets/terms_text.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/features/account/domain/signup_request.dart';
import 'package:garbage_out/src/features/account/presentation/signup_view_model.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/app_form_text_field.dart';
import '../../../common_widgets/app_text_button.dart';
import '../../../common_widgets/loading_page.dart';
import '../../../common_widgets/my_alert_box.dart';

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
  final TextEditingController _signupRoleController = TextEditingController();

  bool _obscureSignupPassword = true;
  bool _agreeSwitch = false;
  String _selectedRole = '- Select A Role -';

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
    _signupRoleController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() => _obscureSignupPassword = !_obscureSignupPassword);
  }

  void _onSignup() {
    final isValid = _signupFormKey.currentState?.saveAndValidate() ?? false;
    if (!isValid) return;

    ref
        .read(signupViewModelProvider.notifier)
        .submitSignupData(
          SignupRequest(
            email: _signupEmailController.text.trim(),
            password: _signupPasswordController.text.trim(),
            firstName: _signupFirstNameController.text.trim(),
            lastName: _signupLastNameController.text.trim(),
            phoneNumber: _signupPhoneNumberController.text.trim(),
          ),
        );

    //context.goNamed(RouteNames.home.name);
  }

  @override
  Widget build(BuildContext context) {
    final showSignupPassword = _signupPasswordController.text.isNotEmpty;
    final signupState = ref.watch(signupViewModelProvider);

    ref.listen(signupViewModelProvider, (previous, next) {
      next.whenOrNull(
        data: (success) {
          if (success == true) {
            context.goNamed(RouteNames.home.name);
          } else {
            showAlertDialog(
              context,
              title: "Signup Failed",
              message: "Incorrect Credentials",
              onPressed: () => context.pop(),
            );
          }
        },
        error: (err, _) {
          showAlertDialog(
            context,
            title: "Signup Failed",
            message: "Incorrect Credentials",
            onPressed: () => context.pop(),
          );
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.garbageOutOnly,
          style: TextStyle(fontWeight: FontWeight.bold, color: paintGreen),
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
                    termTxt: AppLocalizations.of(context)!.signUp,
                    termTxtOne: AppLocalizations.of(context)!.forGarbageOut,
                    color: paintGreen,
                  ),
                  gph20,
                  FormBuilder(
                    key: _signupFormKey,
                    child: Column(
                      children: [
                        AppFormTextField(
                          controller: _signupFirstNameController,
                          name: 'FirstName',
                          label: AppLocalizations.of(context)!.firstName,
                          prefixIcon: Icon(CupertinoIcons.person),
                          helperText: "*Required",
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(
                              errorText: 'First Name is required',
                            ),
                          ]),
                        ),
                        gph20,
                        AppFormTextField(
                          controller: _signupLastNameController,
                          name: 'LastName',
                          label: AppLocalizations.of(context)!.lastName,
                          helperText: "*Required",
                          prefixIcon: Icon(CupertinoIcons.person),
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(
                              errorText: 'Last Name is required',
                            ),
                          ]),
                        ),
                        gph20,
                        AppFormTextField(
                          controller: _signupEmailController,
                          name: "Email",
                          label: AppLocalizations.of(context)!.email,
                          keyboardType: TextInputType.emailAddress,
                          helperText: "*Required",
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
                          controller: _signupPhoneNumberController,
                          name: 'PhoneNumber',
                          label: AppLocalizations.of(context)!.phoneNumber,
                          prefixIcon: Icon(CupertinoIcons.phone),
                          helperText: "*Required",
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
                        AppFormTextField(
                          controller: _signupPasswordController,
                          name: "Password",
                          label: AppLocalizations.of(context)!.password,
                          prefixIcon: Icon(CupertinoIcons.lock),
                          obscureText: _obscureSignupPassword,
                          helperText: "*Required",
                          suffixIcon: IconButton(
                            tooltip: _obscureSignupPassword
                                ? 'Visibility Off'
                                : 'Visibility',
                            onPressed: _togglePasswordVisibility,
                            icon: Icon(
                              _obscureSignupPassword
                                  ? CupertinoIcons.eye_slash
                                  : CupertinoIcons.eye,
                              //color: showPassword ? grayGreen : Colors.black26,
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
                  AppFormDropDownField(
                    name: 'Role',
                    items: ['- Select A Role -', 'CUSTOMER', 'WASTE_COLLECTOR'],
                    selectedStatus: '- Select A Role -',
                    helperText: "*Required",
                    applyUpperName: false,
                    prefixIcon: Icon(CupertinoIcons.person_2),
                    onChanged: (value) {
                      setState(() {
                        _selectedRole = value;
                      });
                    },
                  ),

                  if (_selectedRole == 'WASTE_COLLECTOR') ...[
                    gph20,
                    AppFormTextField(
                      controller: _signupRoleController,
                      name: "VehicleNumber",
                      label: "Vehicle Number",
                      helperText: "*Required",
                      prefixIcon: Icon(CupertinoIcons.car),
                      keyboardType: TextInputType.phone,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                          errorText: 'Vehicle Number is required',
                        ),
                      ]),
                    ),
                  ],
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
                              AppLocalizations.of(context)!.agreeTerms,
                              style: TextStyle(
                                color: darkGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TermsText(
                              onTap: () {},
                              termTxt: AppLocalizations.of(context)!.readMore,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  gph20,
                  gph10,
                  AppTextButton(
                    text: signupState.isLoading
                        ? 'Loading ...'
                        : AppLocalizations.of(context)!.signUp,
                    onPressed: () => context.goNamed(
                      RouteNames.home.name,
                    ), //signupState.isLoading ? null : _onSignup,,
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
                    onTap: () => context.goNamed(RouteNames.login.name),
                    termTxt: AppLocalizations.of(context)!.alreadyAccount,
                    termTxtOne: AppLocalizations.of(context)!.logIn,
                    color: paintGreen,
                  ),
                ],
              ),
            ),
            signupState.isLoading ? LoadingPage() : Container(),
          ],
        ),
      ),
    );
  }
}
