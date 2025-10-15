import 'package:connexistechnologies/screens/auth/forgot_password_screen.dart';
import 'package:connexistechnologies/screens/layout/master_layout.dart';
import 'package:connexistechnologies/screens/layout/top_container_layout.dart';
import 'package:connexistechnologies/services/auth_service.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/values/styles.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_full_width_botton.dart';
import 'package:flutter/material.dart';

class VerifyResetPasswordCodeScreen extends StatefulWidget {
  static const id = '/reset_password_code_screen';
  final String email;

  VerifyResetPasswordCodeScreen({required this.email});

  @override
  _VerifyResetPasswordCodeScreenState createState() =>
      _VerifyResetPasswordCodeScreenState();
}

class _VerifyResetPasswordCodeScreenState
    extends State<VerifyResetPasswordCodeScreen> {
  final TextEditingController _code = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    _authService.context = context;
    final focusNode = FocusNode();

    return BaseWidget(builder: (context, sizingInformation) {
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
                      'Verify Code',
                      style: TextStyle(
                          color: AppColors.black,
                          fontSize: sizingInformation.fonts.eighteen,
                          fontFamily: 'CeraPro Light',
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 2,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: sizingInformation.blockSizeHorizontal * 4,
                      ),
                      child: Text(
                        'Please check your email inbox to get code',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.info,
                          fontSize: sizingInformation.fonts.fourteen,
                          fontFamily: 'CeraPro Light',
                        ),
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 5,
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Code',
                        style: TextStyle(
                          color: AppColors.info,
                          fontSize: sizingInformation.fonts.twelve,
                          fontFamily: 'CeraPro Light',
                        ),
                      ),
                    ),
                    TextFormField(
                      controller: _code,
                      maxLines: 1,
                      onFieldSubmitted: (v) {
                        FocusScope.of(context).requestFocus(focusNode);
                      },
                      autocorrect: false,
                      style: Styles.kTextFormFieldStyle(sizingInformation),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'Enter code here',
                        Icons.lock_outline_rounded,
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 6,
                    ),
                    CustomFullWidthButton(
                      sizingInformation: sizingInformation,
                      text: 'Verify Code',
                      onPressed: () {
                        _authService.verifyResetPasswordCode(
                            widget.email, _code.text);
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: sizingInformation.safeBlockHorizontal * 100,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(this.context,
                        ForgotPasswordScreen.id, (route) => false);
                  },
                  child: Text(
                    'Back',
                    style: Styles.kLabelTwelve(
                      sizingInformation.fonts.twelve,
                      AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
