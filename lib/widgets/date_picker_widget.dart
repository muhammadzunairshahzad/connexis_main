import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomDatePicker extends StatefulWidget {
  final SizingInformation sizingInformation;
  final ValueChanged<DateTime> onDateChanged;
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final DateFormat? dateFormat;
  final FocusNode? focusNode;
  final String? labelText;
  final Icon? prefixIcon;
  final Icon? suffixIcon;
  final Color? color;

  CustomDatePicker({
    Key? key,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.focusNode,
    this.dateFormat,
    this.color,
    required this.sizingInformation,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    required this.onDateChanged,
  })  : assert(!initialDate.isBefore(firstDate),
            'initialDate must be on or after firstDate'),
        assert(!initialDate.isAfter(lastDate),
            'initialDate must be on or before lastDate'),
        assert(!firstDate.isAfter(lastDate),
            'lastDate must be on or after firstDate'),
        super(key: key);

  @override
  _MyTextFieldDatePicker createState() => _MyTextFieldDatePicker();
}

class _MyTextFieldDatePicker extends State<CustomDatePicker> {
  late TextEditingController _controllerDate;
  late DateFormat _dateFormat;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();

    _dateFormat = widget.dateFormat ?? DateFormat('yyyy-MM-dd');

    _selectedDate = widget.initialDate;

    _controllerDate = TextEditingController();
    _controllerDate.text = _dateFormat.format(_selectedDate);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.color ?? AppColors.white,
      child: TextField(
        style: TextStyle(
          fontSize: widget.sizingInformation.safeBlockHorizontal * 3.7,
        ),
        focusNode: widget.focusNode,
        controller: _controllerDate,
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: widget.prefixIcon ??
              Icon(
                Icons.date_range,
                color: AppColors.primary,
              ),
          suffixIcon: widget.suffixIcon ??
              Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.black,
              ),
          prefixStyle: TextStyle(
            color: AppColors.primary,
          ),
          labelText: widget.labelText,
          labelStyle: TextStyle(color: AppColors.primary),
          hoverColor: AppColors.primary,
          fillColor: AppColors.primary,
          focusColor: AppColors.primary,
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.info),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.black),
          ),
        ),
        onTap: () => _selectDate(context),
        readOnly: true,
      ),
    );
  }

  @override
  void dispose() {
    _controllerDate.dispose();
    super.dispose();
  }

  Future<Null> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: widget.firstDate,
      lastDate: widget.lastDate,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      _selectedDate = pickedDate;
      _controllerDate.text = _dateFormat.format(_selectedDate);
      widget.onDateChanged(_selectedDate);
    }

    widget.focusNode?.nextFocus();
  }
}
