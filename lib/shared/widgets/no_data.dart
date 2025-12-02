import 'package:flutter/material.dart';
import 'package:practical_test/l10n/app_localizations.dart';

import 'exception_widget.dart';

class NoDataWidget extends StatelessWidget {
  const NoDataWidget({super.key, this.title, this.onPressed});
  final String? title;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return onPressed != null
        ? ExceptionWidget(
          message: title ?? AppLocalizations.of(context)!.noData,
          onPressed: onPressed,
          isFromNoDataWidget: true,
        )
        : Center(child: Text(title ?? AppLocalizations.of(context)!.noData));
  }
}
