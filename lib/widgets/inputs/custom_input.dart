import 'package:dsw55184/utils/my_colors.dart';
import 'package:flutter/material.dart';

class CustomInput extends StatefulWidget {
  final String textLabel;
  final TextEditingController controller;
  final String? prefixIcon;
  final String? suffixIcon;
  final bool obscure;
  final int minLine;
  final int maxLine;
  final FormFieldValidator<String>? validator;
  final FormFieldValidator<String>? onSaved;


  const CustomInput({
    required this.textLabel,
    required this.controller,
    super.key,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onSaved,
    this.obscure = false,
    this.minLine = 1,
    this.maxLine = 1,
  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscure;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: widget.controller,
          obscureText: _obscureText,
          minLines: widget.obscure ? 1 : widget.minLine,
          maxLines: widget.obscure ? 1 : widget.maxLine,
          keyboardType: widget.maxLine > 1
              ? TextInputType.multiline
              : TextInputType.text,
          textInputAction: widget.maxLine > 1
              ? TextInputAction.newline
              : TextInputAction.next,
          validator: widget.validator,
          onSaved: widget.validator,
          decoration: InputDecoration(
            filled: true,
            labelText: widget.textLabel,
            fillColor: MyColors.whiteColor,
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 20,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: MyColors.purpleBorderColor,
                width: 2,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: MyColors.purpleBorderColor,
                width: 2,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: MyColors.purpleBorderColor,
                width: 3,
              ),
            ),
            prefixIcon: widget.prefixIcon != null
                ? Image.asset(widget.prefixIcon!)
                : null,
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
