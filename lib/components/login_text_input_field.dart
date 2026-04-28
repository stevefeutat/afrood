import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextInputField extends StatefulWidget {
  final TextEditingController textEditingController;
  final String hinText;
  final bool obscureText;
  final Icon prefixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextInputType? keyboardType;
  const TextInputField(
      {super.key,
      required this.prefixIcon,
      required this.textEditingController,
      required this.hinText,
      this.inputFormatters,
      this.validator,
      this.keyboardType,
      this.onChanged,
      required this.obscureText});

  @override
  State<TextInputField> createState() => _TextInputFieldState();
}

class _TextInputFieldState extends State<TextInputField> {
  bool _obscureText = true;

  // Toggles the password show status
  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: widget.onChanged,
      inputFormatters: widget.inputFormatters,
      controller: widget.textEditingController,
      obscureText: widget.obscureText ? _obscureText : !_obscureText,
      decoration: InputDecoration(
        suffixIcon: widget.obscureText
            ? IconButton(
                onPressed: _toggle,
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                ),
                color: Theme.of(context).colorScheme.primary,
              )
            : IconButton(
                onPressed: widget.textEditingController.clear,
                icon: Icon(
                  Icons.clear,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
        prefixIcon: widget.prefixIcon,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
          ),
        ),
        fillColor: Colors.white,
        filled: true,
        hintText: widget.hinText,
        hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
      validator: widget.validator,
      keyboardType: widget.keyboardType,
    );
  }
}
