import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/custom_flat_button.dart';
import 'package:flutter/material.dart';

class CustomerAlertDialog extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback? onPressed;

  CustomerAlertDialog(
      {required this.title, required this.content, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.all(5.0),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(32.0))),
      title: Text(
        title,
        softWrap: true,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: title == 'Success' ? AppColors.brightGreen : AppColors.primary,
          decoration: TextDecoration.none,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          fontFamily: 'OpenSans',
        ),
      ),
      content: Container(
        height: 100,
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Flexible(
              child: Text(
                content,
                softWrap: true,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  decoration: TextDecoration.none,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 10.0),
              child: CustomFlatButton(
                title: 'OK',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                textColor: Colors.black54,
                onPressed: () {
                  Navigator.of(context).pop();
                },
                splashColor: Colors.black12,
                borderColor: Colors.black12,
                borderWidth: 2,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
