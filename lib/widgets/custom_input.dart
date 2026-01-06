import "package:dsw55184/utils/my_colors.dart";
import "package:flutter/material.dart";

class CustomInput extends StatefulWidget {
  final String hint;
  final bool obscure;
  final String prefixIcon;
  final String? suffixIcon;

  final TextEditingController controller;

  const CustomInput({
    super.key,
    required this.hint,
    required this.controller,
    required this.prefixIcon,
    this.suffixIcon,
    this.obscure = false
  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}
    class _CustomInputState extends State<CustomInput>{
  bool _obscureText = false;
  @override
  Widget build(BuildContext context) {
    @override
    void initState(){
      super.initState();
      _obscureText = widget.obscure;
    }
    return TextField(
      controller: widget.controller,
      obscureText: _obscureText,
      decoration: InputDecoration(
        hintText: widget.hint,
        filled: true,
        fillColor: MyColors.whiteColor,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: MyColors.purpleBorderColor, width: 2.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: MyColors.purpleBorderColor, width: 2.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: MyColors.purpleBorderColor, width: 3.0),
          ),
          prefixIcon: Image.asset(widget.prefixIcon),
          suffixIcon:  widget.obscure && widget.suffixIcon != null ? IconButton(
            icon: Image.asset(widget.suffixIcon!),
            onPressed: () {
              setState(() {
                _obscureText = !_obscureText;
              });
            },
          ) : null,
      ),
    );

  }
}

