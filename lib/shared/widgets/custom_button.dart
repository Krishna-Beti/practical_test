import 'package:flutter/material.dart';
import 'package:practical_test/shared/constants/colors.dart';
import 'package:practical_test/shared/utils/responsive_manager.dart';
import 'package:practical_test/shared/utils/textstyles/textstyles.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    this.btnText,
    this.btnTextStyle,
    this.onPressed,
    this.width,
    this.height,
    this.showLoader = false,
    this.padding,
    this.decoration,
    this.buttonColor,
    this.textColor,
    this.childWidget,
    this.isDisabled,
    this.borderRadius,
    this.loaderColor
  });

  final String? btnText;
  final TextStyle? btnTextStyle;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final bool? showLoader;
  final EdgeInsets? padding;
  final BoxDecoration? decoration;
  final Color? buttonColor;
  final Color? textColor;
  final Widget? childWidget;
  final bool? isDisabled;
  final BorderRadius? borderRadius;
  final Color? loaderColor;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  final EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: ResponsiveManager.width(1.4),
    vertical: ResponsiveManager.width(1),
  );

  @override
  Widget build(BuildContext context) {
    // Get the button color, considering disabled and loading states
    final Color buttonColor = widget.isDisabled ?? false ? kLightGrey : _getButtonColor();

    return SizedBox(
      width: widget.width ?? MediaQuery.of(context).size.width,
      height: ResponsiveManager.height(widget.height ?? 6.5),
      child: MaterialButton(
        // Always provide a non-nul
        //l handler to maintain appearance
        onPressed: widget.onPressed == null || widget.showLoader == true
            ? () {} // Empty function to keep button enabled visually
            : widget.onPressed,
        // Disable splashes when button should be inactive
        splashColor: widget.onPressed == null || widget.showLoader == true
            ? Colors.transparent
            : null,
        highlightColor: widget.onPressed == null || widget.showLoader == true
            ? Colors.transparent
            : null,
        hoverColor: widget.onPressed == null || widget.showLoader == true
            ? Colors.transparent
            : null,
        color: buttonColor,
        padding: widget.padding ?? padding,
        shape: RoundedRectangleBorder(
          borderRadius: widget.borderRadius ?? BorderRadius.circular(16),
        ),
        child: AbsorbPointer(
          // Absorb pointer events when showing loader or disabled
          absorbing: widget.showLoader == true || widget.onPressed == null,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeIn,
            child: widget.showLoader == true
                ? _buildLoader()
                : widget.childWidget ?? _buildButtonText(),
          ),
        ),
      ),
    );
  }

  Color _getButtonColor() {
    // Default color logic
    if (widget.onPressed == null) {
      return (widget.buttonColor ?? kPrimaryColor).withOpacity(0.7);
    }
    return widget.buttonColor ?? kPrimaryColor;
  }

  Widget _buildLoader() {
    return SizedBox(
      height: 20,
      width: 20,
      child: CircularProgressIndicator(
        color: widget.loaderColor ?? kWhite,
        strokeWidth: 2,
      ),
    );
  }

  Widget _buildButtonText() {
    return Text(
      widget.btnText ?? "",
      key: ValueKey<String>(widget.btnText ?? ""),
      style: widget.btnTextStyle ??
          text16w400Primary.copyWith(
            color: widget.isDisabled ?? false ? kGrey : (widget.textColor ?? kWhite),
          ),
    );
  }
}
