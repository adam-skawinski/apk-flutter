import "package:dsw55184/utils/my_colors.dart";
import "package:flutter/material.dart";

class CustomInput extends StatefulWidget {
  final bool obscure;
  final String prefixIcon;
  final String? suffixIcon;
  final String textLabel;

  final TextEditingController controller;

  final bool showError;
  final String? errorText;

  const CustomInput({
    super.key,
    required this.textLabel,
    required this.controller,
    required this.prefixIcon,
    this.showError = false,
    this.obscure = false,
    this.errorText,
    this.suffixIcon,

  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  bool _obscureText = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: widget.controller,
          obscureText: widget.obscure ? !_obscureText : false,
          decoration: InputDecoration(
            filled: true,
            labelText: widget.textLabel,
            fillColor: MyColors.whiteColor,
            errorText: widget.errorText,
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 2.0)
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 20,
            ),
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
            suffixIcon: widget.obscure && widget.suffixIcon != null
                ? IconButton(
                    icon: Image.asset(widget.suffixIcon!),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
