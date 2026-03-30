import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class AppInputBox extends StatefulWidget {
  final TextEditingController? controller;
  final String hintText;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final Gradient gradient;
  final double borderRadius;
  final String placeHolder;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isReadOnly;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;
  final int? maxline;
  final int? maxlength;

  const AppInputBox({
    super.key,
    this.controller,
    required this.placeHolder,
    required this.hintText,
    this.prefixIcon,
    this.keyboardType,
    this.onChanged,
    this.borderRadius = 8.0,
    this.gradient = AppColors.gradient1,
    this.inputFormatters,
    this.validator,
    this.maxline,
    this.suffixIcon,
    this.maxlength,
    this.isReadOnly = false,
    this.onTap,
  });

  @override
  State<AppInputBox> createState() => _AppInputBoxState();
}

class _AppInputBoxState extends State<AppInputBox> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });

      if (!_focusNode.hasFocus) {
        _validate();
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _validate() {
    final value = widget.controller?.text;
    final error = widget.validator?.call(value);
    setState(() {
      _errorText = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        widget.placeHolder.isEmpty
            ? SizedBox.shrink()
            : Padding(
          padding: const EdgeInsets.only(left: 7),
          child: Text(
            widget.placeHolder,
            style: AppTextStyles.bodyBold2.copyWith(
              color: _isFocused ? AppColors.primary2 : AppColors.secondryBlack,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            gradient: _isFocused ? widget.gradient : null,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            color: _isFocused ? null : AppColors.grey20,
          ),
          padding: const EdgeInsets.all(2),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.grey20,
              borderRadius: BorderRadius.circular(widget.borderRadius - 1),
            ),
            child: TextFormField(
              onTap: widget.onTap,
              readOnly: widget.isReadOnly,
              maxLength: widget.maxlength,
              maxLines: widget.maxline,
              onTapOutside: (event) {
                FocusScope.of(context).unfocus();
                _validate();
              },
              validator: widget.validator,
              autovalidateMode: AutovalidateMode.disabled,
              inputFormatters: widget.inputFormatters,
              focusNode: _focusNode,
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              onChanged: (val) {
                widget.onChanged?.call(val);
                _validate();
              },
              decoration: InputDecoration(
                errorStyle: const TextStyle(height: 0, fontSize: 0),
                hintStyle: AppTextStyles.bodyBold2.copyWith(color: AppColors.secondryLight),
                counterText: '',
                prefixIcon: widget.prefixIcon,
                suffixIcon: widget.suffixIcon,
                hintText: widget.hintText,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius - 1),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
              ),
            ),
          ),
        ),
        if (_errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 8),
            child: Text(
              _errorText!,
              style: AppTextStyles.bodyBold2.copyWith(color: AppColors.tratteryRed),
            ),
          ),
      ],
    );
  }
}

