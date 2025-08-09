import 'package:enently/app_them.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DefaultTextFormField extends StatefulWidget {
  String hintText;
  TextEditingController? Controller;
  void Function(String)? onChange;
  String? prefixIconImageName;
  String? Function(String?)? validator;
  bool isPassword;

  DefaultTextFormField({
    required this.hintText,
    this.onChange,
    this.Controller,
    this.prefixIconImageName,
    this.validator,
    this.isPassword = false,
  });

  @override
  State<DefaultTextFormField> createState() => _DefaultTextFormFieldState();
}

class _DefaultTextFormFieldState extends State<DefaultTextFormField> {
  late bool isObscure = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.Controller,
      onChanged: widget.onChange,
      minLines: 1,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: widget.prefixIconImageName == null
            ? null
            : SvgPicture.asset(
                "assets/svg/${widget.prefixIconImageName}.svg",
                height: 24,
                width: 24,
                fit: BoxFit.scaleDown,
              ),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  isObscure = !isObscure;
                  setState(() {});
                },
                icon: Icon(
                  isObscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: App_Them.gray,
                ),
              )
            : null,
      ),
      validator: widget.validator,

      obscureText: isObscure,
      //bscureText: true ➜ يخفي النص (يظهر كنقاط •••••)، ويُستخدم في حقول كلمة السر.
      //obscureText: false ➜ يعرض النص كما هو.
      //---------------------------------------------------------------
      autovalidateMode: AutovalidateMode.onUserInteraction,

      ///يُستخدم داخل TextFormField أو Form في Flutter علشان يتحكم متى يبدأ التحقق من صحة البيانات (validation).
      //----------------------------------------------------------------------------
      onTapUpOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      //لما المستخدم يضغط بإيده (tap) بره الحقل أو العنصر (مثلاً مش على TextFormField)
      // يتم إلغاء التركيز (unfocus)، وبالتالي الكيبورد يقفل.
    );
  }
}
