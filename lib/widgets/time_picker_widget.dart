import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class CustomTimePicker extends StatefulWidget {
  final SizingInformation sizingInformation;
  final FocusNode? focusNode;
  final ValueChanged<TimeOfDay>? onTimeChanged;
  final TimeOfDay? initialTime;
  final String? labelText;
  final Icon? prefixIcon;
  final Icon? suffixIcon;

  const CustomTimePicker(
      {Key? key,
      this.focusNode,
      this.labelText,
      this.prefixIcon,
      this.suffixIcon,
      required this.sizingInformation,
      this.initialTime,
      @required this.onTimeChanged})
      : super(key: key);

  @override
  _CustomTimePickerState createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  late TextEditingController timeController;
  late TimeOfDay selectedTime;

  @override
  void initState() {
    // TODO: implement initState
    timeController = TextEditingController();
    selectedTime = widget.initialTime!;
    timeController.text = _formatTime(widget.initialTime!);
    super.initState();
  }

  @override
  void dispose() {
    timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: TextField(
        style: TextStyle(
          fontSize: widget.sizingInformation.safeBlockHorizontal * 3.7,
        ),
        textAlignVertical: TextAlignVertical.center,
        focusNode: widget.focusNode,
        controller: timeController,
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: widget.prefixIcon ??
              Icon(
                Icons.watch_later_outlined,
                size: widget.sizingInformation.safeBlockHorizontal * 7,
                color: AppColors.grey,
              ),
          suffixIcon: widget.suffixIcon,
          labelText: widget.labelText,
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
        onTap: () => _showTimePicker(),
        readOnly: true,
      ),
    );
  }

  Future<void> _showTimePicker() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              secondary: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (pickedTime != null)
      setState(() {
        selectedTime = pickedTime;

        timeController.text = _formatTime(selectedTime);
        widget.onTimeChanged!(selectedTime);
      });

    if (widget.focusNode != null) {
      widget.focusNode?.nextFocus();
    }
  }

  String _formatTime(TimeOfDay time) {
    final String _hour =
        time.hour < 10 ? '0${time.hour}' : time.hour.toString();
    final String _minute =
        time.minute < 10 ? '0${time.minute}' : time.minute.toString();
    return _hour + ' : ' + _minute;
  }
}
