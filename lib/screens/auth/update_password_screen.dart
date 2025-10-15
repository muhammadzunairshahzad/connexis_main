import 'package:connexistechnologies/screens/layout/master_layout.dart';
import 'package:connexistechnologies/screens/layout/top_container_layout.dart';
import 'package:connexistechnologies/services/auth_service.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/values/styles.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_full_width_botton.dart';
import 'package:flutter/material.dart';

class UpdatePasswordScreen extends StatefulWidget {
  static const id = '/change_password_screen';
  final String codeId;

  UpdatePasswordScreen({required this.codeId});

  @override
  _UpdatePasswordScreenState createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    // _authService.context = context;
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
                      'Update Password',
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
                        'Enter your new password',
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
                        'Password',
                        style: TextStyle(
                          color: AppColors.info,
                          fontSize: sizingInformation.fonts.twelve,
                          fontFamily: 'CeraPro Light',
                        ),
                      ),
                    ),
                    TextFormField(
                      textInputAction: TextInputAction.next,
                      obscureText: true,
                      controller: _password,
                      maxLines: 1,
                      onFieldSubmitted: (v) {
                        FocusScope.of(context).requestFocus(focusNode);
                      },
                      autocorrect: false,
                      style: Styles.kTextFormFieldStyle(sizingInformation),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'Enter your password',
                        Icons.lock_outline_rounded,
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 5,
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Re-enter Password',
                        style: TextStyle(
                          color: AppColors.info,
                          fontSize: sizingInformation.fonts.twelve,
                          fontFamily: 'CeraPro Light',
                        ),
                      ),
                    ),
                    TextFormField(
                      focusNode: focusNode,
                      obscureText: true,
                      controller: _confirmPassword,
                      maxLines: 1,
                      autocorrect: false,
                      style: Styles.kTextFormFieldStyle(sizingInformation),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'Re-enter your password',
                        Icons.lock_outline_rounded,
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockVertical * 6,
                    ),
                    CustomFullWidthButton(
                      sizingInformation: sizingInformation,
                      text: 'Update Password',
                      onPressed: () {
                        _authService.updatePassword(widget.codeId,
                            _password.text, _confirmPassword.text);
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
