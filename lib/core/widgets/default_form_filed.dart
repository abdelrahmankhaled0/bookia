import 'package:bookia/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: must_be_immutable
class DefaultFormFiled extends StatelessWidget {
  const DefaultFormFiled({
    super.key,
    required this.controller,
    this.text,
    this.validator,
    this.suffixIcon,
    this.onSuffixPressed,
    this.readOnly,
    this.type,
    this.inputFormatters,
    this.onTap,
  });

  final TextEditingController controller;

  final String? text;

  final String? Function(String?)? validator;

  final Widget? suffixIcon;
  final VoidCallback? onSuffixPressed;
  final bool? readOnly;

  final TextInputType? type;

  final List<TextInputFormatter>? inputFormatters;

  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly ?? false,
      controller: controller,
      validator: validator,
      keyboardType: type,
      cursorColor: AppColors.primaryColor,
      inputFormatters: inputFormatters,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: text,
        suffixIcon: suffixIcon != null
            ? IconButton(onPressed: onSuffixPressed, icon: suffixIcon!)
            : null,
      ),
    );
  }
}

class DefaultPasswordFormFiled extends StatefulWidget {
  const DefaultPasswordFormFiled({
    super.key,
    required this.controller,
    this.text,
    this.validator,
    this.suffixIcon,
  });

  final TextEditingController controller;

  final String? text;

  final String? Function(String?)? validator;

  final Widget? suffixIcon;

  @override
  State<DefaultPasswordFormFiled> createState() =>
      _DefaultPasswordFormFiledState();
}

class _DefaultPasswordFormFiledState extends State<DefaultPasswordFormFiled> {
  bool isPassword = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: isPassword,
      validator: widget.validator,
      keyboardType: TextInputType.visiblePassword,
      cursorColor: AppColors.primaryColor,
      decoration: InputDecoration(
        suffixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
        label: Text(widget.text!),
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              isPassword = !isPassword;
            });
          },
          child: widget.suffixIcon,
        ),
      ),
    );
  }
}
