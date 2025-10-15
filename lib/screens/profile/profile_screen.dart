import 'package:connexistechnologies/models/profile_model.dart';
import 'package:connexistechnologies/partials/background_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/services/auth_service.dart';
import 'package:connexistechnologies/services/profile_service.dart';
import 'package:connexistechnologies/utilities/core/validator.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/values/styles.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_full_width_botton.dart';
import 'package:connexistechnologies/widgets/custom_full_width_outline_button.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:flutter/material.dart';

import '../../partials/footer_partial.dart';

class ProfileScreen extends StatefulWidget {
  static const id = '/myprofile';

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  AuthService _authService = AuthService();
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _dateOfBirth = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phoneNumber = TextEditingController();
  final FocusNode _lastNameFocusNode = FocusNode();
  final FocusNode _dateOfBirthFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _phoneNumberFocusNode = FocusNode();
  final ProfileService _profileService = ProfileService();
  ProfileModel _profileModel = ProfileModel();
  final SecureStorage storage = SecureStorage();
  bool showAppBar = true;
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.offset > 65) {
        setState(() {
          showAppBar = false;
        });
      } else {
        setState(() {
          showAppBar = true;
        });
      }
    });
    _fetchData();
  }

  _fetchData() async {
    await storage.readStore('username');
    _profileService.info().then((ProfileModel? profileModel) => {
          setState(() {
            _profileModel = profileModel!;
            _firstName.text = _profileModel.firstName;
            _lastName.text = _profileModel.lastName;
            _dateOfBirth.text = _profileModel.dateOfBirth;
            _email.text = _profileModel.email;
            _phoneNumber.text = _profileModel.phoneNumber;
          }),
        });
  }

  _showDatePicker() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _dateOfBirth.text != ''
          ? DateTime.parse(_dateOfBirth.text)
          : DateTime.now(),
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime.now().add(Duration(hours: 1)),
    );

    if (pickedDate != null) {
      setState(() {
        _dateOfBirth.text = pickedDate.year.toString() +
            '-' +
            pickedDate.month.toString() +
            '-' +
            pickedDate.day.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    _profileService.context = context;
    _authService.context = context;

    return BaseWidget(builder: (context, SizingInformation sizingInformation) {
      return Container(
        child: Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                BackgroundPartial(
                  sizingInformation: sizingInformation,
                ),
                Column(
                  children: [
                    HeaderPartial(
                      sizingInformation: sizingInformation,
                      addNavigation: true,
                      showAppBar: showAppBar,
                    ),
                    _bodyContainer(sizingInformation),
                  ],
                )
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _bodyContainer(SizingInformation sizingInformation) {
    return Expanded(
      child: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          children: [
            WhiteContainerWidget(
              sizingInformation: sizingInformation,
              verticalPadding: sizingInformation.safeBlockHorizontal * 2,
              horizontalPadding: sizingInformation.safeBlockHorizontal * 2,
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        'My Profile',
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: sizingInformation.fonts.eighteen,
                          fontFamily: 'CeraPro Light',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 5,
                    ),
                    Text(
                      'First Name',
                      style: TextStyle(
                        color: AppColors.info,
                        fontSize: sizingInformation.fonts.twelve,
                        fontFamily: 'CeraPro Light',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextFormField(
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.text,
                      controller: _firstName,
                      maxLines: 1,
                      autocorrect: false,
                      onFieldSubmitted: (v) {
                        FocusScope.of(context).requestFocus(_lastNameFocusNode);
                      },
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: sizingInformation.fonts.fourteen,
                      ),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'Enter your first name',
                        Icons.person,
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 5,
                    ),
                    Text(
                      'Last Name',
                      style: TextStyle(
                        color: AppColors.info,
                        fontSize: sizingInformation.fonts.twelve,
                        fontFamily: 'CeraPro Light',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextFormField(
                      focusNode: _lastNameFocusNode,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.text,
                      controller: _lastName,
                      maxLines: 1,
                      autocorrect: false,
                      onFieldSubmitted: (v) {
                        FocusScope.of(context)
                            .requestFocus(_dateOfBirthFocusNode);
                      },
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: sizingInformation.fonts.fourteen,
                      ),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'Enter your last name',
                        Icons.person,
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 5,
                    ),
                    Text(
                      'Date of Birth',
                      style: TextStyle(
                        color: AppColors.info,
                        fontSize: sizingInformation.fonts.twelve,
                        fontFamily: 'CeraPro Light',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextFormField(
                      focusNode: _dateOfBirthFocusNode,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.text,
                      controller: _dateOfBirth,
                      maxLines: 1,
                      onTap: () => _showDatePicker(),
                      autocorrect: false,
                      onFieldSubmitted: (v) {
                        FocusScope.of(context).requestFocus(_emailFocusNode);
                      },
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: sizingInformation.fonts.fourteen,
                      ),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'YYYY-MM-DD',
                        Icons.calendar_today,
                      ),
                      // readOnly: true,
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 5,
                    ),
                    Text(
                      'Email Address',
                      style: TextStyle(
                        color: AppColors.info,
                        fontSize: sizingInformation.fonts.twelve,
                        fontFamily: 'CeraPro Light',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextFormField(
                      focusNode: _emailFocusNode,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.emailAddress,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: _email,
                      maxLines: 1,
                      autocorrect: false,
                      onFieldSubmitted: (v) {
                        FocusScope.of(context)
                            .requestFocus(_phoneNumberFocusNode);
                      },
                      validator: Validator.validateEmailAddress,
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: sizingInformation.fonts.fourteen,
                      ),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'Enter your email',
                        Icons.mail_outline_sharp,
                      ),
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 5,
                    ),
                    Text(
                      'Phone Number',
                      style: TextStyle(
                        color: AppColors.info,
                        fontSize: sizingInformation.fonts.twelve,
                        fontFamily: 'CeraPro Light',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextFormField(
                      focusNode: _phoneNumberFocusNode,
                      textInputAction: TextInputAction.done,
                      keyboardType: TextInputType.number,
                      controller: _phoneNumber,
                      maxLines: 1,
                      autocorrect: false,
                      onFieldSubmitted: (v) {
                        FocusScope.of(context)
                            .requestFocus(_phoneNumberFocusNode);
                      },
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: sizingInformation.fonts.fourteen,
                      ),
                      decoration: Styles.kTextFormFieldDecoration(
                        sizingInformation,
                        'Enter your phone number',
                        Icons.phone,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 6,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizingInformation.safeBlockHorizontal * 7,
              ),
              child: CustomFullWidthButton(
                sizingInformation: sizingInformation,
                text: 'UPDATE PROFILE',
                onPressed: () {
                  _profileService.update(
                    firstName: _firstName.text,
                    lastName: _lastName.text,
                    phoneNumber: _phoneNumber.text,
                    dateOfBirth: _dateOfBirth.text,
                    email: _email.text,
                  );
                },
              ),
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 3,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizingInformation.safeBlockHorizontal * 7,
              ),
              child: CustomFullWidthOutlineButton(
                sizingInformation: sizingInformation,
                text: 'LOGOUT',
                onPressed: () => _authService.logout(),
              ),
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 20,
            ),
            FooterPartial(
              sizingInformation: sizingInformation,
              homeActive: false,
              profileActive: true,
              supportActive: false,
            ),
          ],
        ),
      ),
    );
  }
}
