import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class CustomCheckboxWidget extends StatefulWidget {
  final SizingInformation sizingInformation;
  bool rememberMe;
  final color;
  final ValueChanged<bool> valueChanged;

  CustomCheckboxWidget({
    required this.sizingInformation,
    required this.rememberMe,
    this.color,
    required this.valueChanged,
    Key? key,
  }) : super(key: key);

  @override
  _CustomCheckboxWidgetState createState() => _CustomCheckboxWidgetState();
}

class _CustomCheckboxWidgetState extends State<CustomCheckboxWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          color: Color(0xFFCCCCCC),
          height: widget.sizingInformation.safeBlockHorizontal * 5,
          width: widget.sizingInformation.safeBlockHorizontal * 5,
          child: Theme(
            data: ThemeData(
              unselectedWidgetColor: Color(0x00FFFF),
            ),
            child: Checkbox(
                value: widget.rememberMe,
                activeColor: widget.color,
                tristate: false,
                onChanged: (newValue) {
                  setState(() {
                    widget.rememberMe = newValue!;
                  });
                  widget.valueChanged(newValue!);
                }),
          ),
        ),
        SizedBox(
          width: widget.sizingInformation.safeBlockHorizontal * 2,
        ),
        Text(
          'Remember Me',
          style: TextStyle(
            fontSize: widget.sizingInformation.fonts.fourteen,
            fontFamily: 'CeraPro Regular',
          ),
        ),
      ],
    );
  }
}
