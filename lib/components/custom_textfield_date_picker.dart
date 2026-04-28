import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:textfield_datepicker/textfield_datepicker.dart';

class CustomTextfieldDatePicker extends StatelessWidget {
  final TextEditingController dateController;

  final String text;
  const CustomTextfieldDatePicker(
      {super.key, required this.text, required this.dateController});

  @override
  Widget build(BuildContext context) {
    return TextfieldDatePicker(
      textfieldDatePickerWidth: 70,
      cupertinoDatePickerBackgroundColor: Colors.white,
      cupertinoDatePickerMaximumDate: DateTime(2099),
      cupertinoDatePickerMaximumYear: 2099,
      cupertinoDatePickerMinimumYear: 2025,
      cupertinoDatePickerMinimumDate: DateTime(2025),
      cupertinoDateInitialDateTime: DateTime.now(),
      materialDatePickerFirstDate: DateTime.now(),
      materialDatePickerInitialDate: DateTime.now(),
      materialDatePickerLastDate: DateTime(2099),
      preferredDateFormat: DateFormat('dd-MMMM-' 'yyyy'),
      textfieldDatePickerController: dateController,
      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
      textCapitalization: TextCapitalization.sentences,
      cursorColor: Colors.black,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.calendar_today,
            color: Theme.of(context).colorScheme.primary),
        suffixIcon: IconButton(
            onPressed: dateController.clear,
            icon: const Icon(
              Icons.clear,
            )),
        helperStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.tertiary,
              fontWeight: FontWeight.bold,
            ),
        focusedBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: Theme.of(context).colorScheme.primary),
            borderRadius: BorderRadius.all(Radius.circular(30.0))),
        enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30.0)),
            borderSide: BorderSide(
              color: Colors.black,
            )),
        hintText: text,
        hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.tertiary,
              fontWeight: FontWeight.bold,
            ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}
