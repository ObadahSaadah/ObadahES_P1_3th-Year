import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomTextField extends StatefulWidget {
  CustomTextField({
    this.obscureText = false,
    // this.isFocused = false,
    @required this.prifixIcon,
    required this.hintText,
    required this.onChange,
    @required this.keyboardType,
    required this.bordercolor,
    required this.enabledBorder,
    required this.hintTextColor,
    @required this.validator,
    @required this.errorText,
    @required this.initialValue,
    @required this.controller,
  });

  // bool? isFocused;
  Icon? prifixIcon;
  bool? obscureText;
  String hintText;
  String? errorText;
  Color hintTextColor;
  Function(String) onChange;
  String? Function(String?)? validator;
  dynamic keyboardType;
  Color bordercolor;
  Color enabledBorder;
  String? initialValue;
  TextEditingController? controller;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  // FocusNode _focusNode = FocusNode();
  // bool _isFocused = false;
  // @override
  // void initState() {
  //   super.initState();
  //   _focusNode.addListener(() {
  //     setState(() {
  //       _isFocused = _focusNode.hasFocus;
  //     });
  //   });
  // }

  // @override
  // void dispose() {
  //   _focusNode.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      // focusNode: _focusNode,
      initialValue: widget.initialValue,
      validator: widget.validator,

      // controller: widget.controller,
      onChanged: widget.onChange,
      obscureText: widget.obscureText!,
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        prefixIcon: widget.prifixIcon,
        labelText: widget.hintText,
        // labelStyle: TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: widget.bordercolor),
          borderRadius: BorderRadius.all(
            Radius.circular(50),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(50)),
          borderSide: BorderSide(color: Colors.purple, width: 2), // عند التركيز
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: widget.enabledBorder),
          borderRadius: BorderRadius.all(
            Radius.circular(50),
          ),
        ),
        hintText: widget.hintText,
        // hintText: _isFocused ? "" : widget.hintText,
        hintStyle: TextStyle(color: widget.hintTextColor),
        errorText: widget.errorText,
      ),
    );
  }
}
