import 'package:connexistechnologies/screens/auth/login_screen.dart';
import 'package:connexistechnologies/screens/layout/master_layout.dart';
import 'package:connexistechnologies/screens/layout/top_container_layout.dart';
import 'package:connexistechnologies/services/auth_service.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/values/styles.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_full_width_botton.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static const id = '/forgot_password_screen';

  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _email = TextEditingController();
  // final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    // _authService.context = context;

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
                      'Forgot Password',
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
                        'Enter the Email associated with your account',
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
                        'Email Address',
                        style: TextStyle(
                          color: AppColors.info,
                          fontSize: sizingInformation.fonts.twelve,
                          fontFamily: 'CeraPro Light',
                        ),
                      ),
                    ),
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      controller: _email,
                      maxLines: 1,
                      autocorrect: false,
                      style: Styles.kTextFormFieldStyle(sizingInformation),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'Enter your email',
                        Icons.mail_outline_sharp,
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 6,
                    ),
                    CustomFullWidthButton(
                      sizingInformation: sizingInformation,
                      text: 'RESET PASSWORD',
                      onPressed: () {
                        // _authService.forgetPassword(_email.text);
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
          // Positioned(
          //   bottom: sizingInformation.safeBlockVertical * 4,
          //   child: Container(
          //     width: sizingInformation.safeBlockHorizontal * 100,
          //     child: Center(
          //       child: GestureDetector(
          //         onTap: null,
          //         child: Text(
          //           'Try another way',
          //           style: Styles.kLabelTwelve(
          //             sizingInformation.fonts.twelve,
          //             AppColors.primary,
          //           ),
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
          Positioned(
            bottom: 0,
            child: Container(
              width: sizingInformation.safeBlockHorizontal * 100,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(
                        this.context, LoginScreen.id, (route) => false);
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
