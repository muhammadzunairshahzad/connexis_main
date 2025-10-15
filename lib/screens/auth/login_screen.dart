import 'dart:async';

import 'package:connexistechnologies/screens/auth/forgot_password_screen.dart';
import 'package:connexistechnologies/screens/layout/master_layout.dart';
import 'package:connexistechnologies/screens/layout/top_container_layout.dart';
import 'package:connexistechnologies/services/auth_service.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/values/styles.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_checkbox.dart';
import 'package:connexistechnologies/widgets/custom_full_width_botton.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatefulWidget {
  static const String id = '/login_screen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();

  final TextEditingController _password = TextEditingController();

  bool rememberMe = false;
  bool visiblePassword = true;
  final StreamController<bool> _checkBoxController = StreamController();

  Stream<bool> get _checkBoxStream => _checkBoxController.stream;

  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _checkBoxController.close();
    // _checkBoxController.close();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    _authService.context = context;

    return BaseWidget(
        builder: (BuildContext context, SizingInformation sizingInformation) {
      return MasterLayout(
        sizingInformation: sizingInformation,
        childrenWidget: [
          TopContainerLayout(
            sizingInformation: sizingInformation,
            childWidget: Image.asset(
              AssetValues.logo,
              height: ((sizingInformation.safeBlockVertical * 30) / 100) * 20,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            top: ((sizingInformation.safeBlockVertical * 30) / 100) * 50,
            right: sizingInformation.safeBlockHorizontal * 7,
            left: sizingInformation.safeBlockHorizontal * 7,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              padding: EdgeInsets.only(
                top: sizingInformation.safeBlockHorizontal * 6,
                left: sizingInformation.safeBlockHorizontal * 5,
                right: sizingInformation.safeBlockHorizontal * 5,
                bottom: sizingInformation.safeBlockHorizontal * 10,
              ),
              child: Form(
                child: Column(
                  children: [
                    Text(
                      'Welcome!',
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: sizingInformation.fonts.eighteen,
                        fontFamily: 'CeraPro Light',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 2,
                    ),
                    Text(
                      'Enter your credentials to continue',
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: sizingInformation.fonts.fourteen,
                        fontFamily: 'CeraPro Light',
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 5,
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Username',
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: sizingInformation.fonts.twelve,
                          fontFamily: 'CeraPro Light',
                        ),
                      ),
                    ),
                    TextFormField(
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.emailAddress,
                      controller: _email,
                      maxLines: 1,
                      autocorrect: false,
                      // onFieldSubmitted: (v) {
                      //   FocusScope.of(context).requestFocus(focusNode);
                      // },
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: sizingInformation.fonts.fourteen,
                      ),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'Enter your username',
                        Icons.mail_outline_sharp,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        } else if (!RegExp(
                                r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                            .hasMatch(value)) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 5,
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Password',
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: sizingInformation.fonts.twelve,
                          fontFamily: 'CeraPro Light',
                        ),
                      ),
                    ),
                    TextFormField(
                      // focusNode: focusNode,
                      obscureText: visiblePassword,
                      controller: _password,
                      maxLines: 1,
                      autocorrect: false,
                      style: TextStyle(color: AppColors.black, fontSize: 16),
                      decoration: InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: AppColors.info),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: AppColors.black),
                        ),
                        suffixIcon: InkWell(
                          onTap: () {
                            setState(() {
                              visiblePassword = !visiblePassword;
                            });
                          },
                          child: visiblePassword
                              ? Icon(
                                  Icons.visibility_off,
                                  color: AppColors.lightGrey,
                                  size: sizingInformation.fonts.fourteen,
                                )
                              : Icon(Icons.visibility,
                                  size: sizingInformation.fonts.fourteen,
                                  color: AppColors.dullBlack),
                        ),
                        hintText: "Enter your password",
                        hintStyle: TextStyle(
                          color: AppColors.black,
                          fontSize: sizingInformation.fonts.fourteen,
                          fontFamily: 'CeraPro Light',
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(right: 20.0),
                          child: Icon(
                            Icons.lock_outline_rounded,
                            color: AppColors.primary,
                            size: sizingInformation.fonts.fourteen,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 5,
                    ),
                    StreamBuilder(
                        stream: _checkBoxStream,
                        initialData: false,
                        builder: (BuildContext context,
                            AsyncSnapshot<bool> snapshot) {
                          return CustomCheckboxWidget(
                              sizingInformation: sizingInformation,
                              rememberMe: snapshot.data!,
                              color: AppColors.primary,
                              valueChanged: (newValue) {
                                _checkBoxController.sink.add(newValue);
                                setState(() {
                                  rememberMe = newValue;
                                });
                                print("remeber me Value $rememberMe");
                                print("Assign Value $newValue");
                              });
                        }),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 6,
                    ),
                    CustomFullWidthButton(
                      sizingInformation: sizingInformation,
                      text: 'Login',
                      onPressed: () {
                        print("${_email.text} ${_password.text} $rememberMe");

                        _authService.login(
                            _email.text, _password.text, rememberMe);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: GestureDetector(
              onTap: () {
                print("OKay");
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) {
                    Navigator.pushNamedAndRemoveUntil(
                        context,
                        ForgotPasswordScreen.id,
                        (Route<dynamic> route) => false);
                  }
                });

                // Navigator.pushNamedAndRemoveUntil(context,
                //       ForgotPasswordScreen.id, (Route<dynamic> route) => false);
              },
              child: Text(
                'Forgot Password?',
                style: Styles.kLabelTwelve(
                  sizingInformation.fonts.twelve,
                  AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
