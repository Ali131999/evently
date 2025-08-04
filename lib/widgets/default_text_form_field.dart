import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DefaultTextFormField extends StatelessWidget {
  String hintText;
  TextEditingController? Controller;
  void Function(String)? onChange;
  String? prefixIconImageName;
  String? Function(String?)? validator;

  DefaultTextFormField({
    required this.hintText,
    this.onChange,
    this.Controller,
    this.prefixIconImageName,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: Controller,
      onChanged: onChange,
      minLines: 1,
      maxLines: null,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIconImageName == null
            ? null
            : SvgPicture.asset(
                "assets/svg/$prefixIconImageName.svg",
                height: 24,
                width: 24,
                fit: BoxFit.scaleDown,
              ),
      ),
      validator: validator,
    );
  }
}
