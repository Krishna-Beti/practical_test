
import 'package:flutter/material.dart';
import 'package:practical_test/l10n/app_localizations.dart';
import 'package:practical_test/shared/utils/responsive_manager.dart';
import 'package:practical_test/shared/utils/textstyles/textstyles.dart';
import 'package:practical_test/shared/widgets/custom_button.dart';

class ExceptionWidget extends StatelessWidget {
  final bool? isFromNoDataWidget;
  final String message;
  final void Function()? onPressed;
  const ExceptionWidget({super.key, required this.message, this.onPressed, this.isFromNoDataWidget });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ResponsiveManager.defaultHorizontalPadding),
      child: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message, style: text16w400Primary, textAlign: TextAlign.center,),
            addVerticalSpace(1.5),
            CustomButton(
              height: ResponsiveManager.height(0.5),
              width: ResponsiveManager.width(30),
              btnTextStyle: text14w500White,
              btnText: isFromNoDataWidget ?? false ? AppLocalizations.of(context)!.refresh : AppLocalizations.of(context)!.retry,
              onPressed: onPressed,
            )
          ],
        ),
      ),
    );
  }
}
