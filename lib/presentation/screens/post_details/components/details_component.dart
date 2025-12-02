import 'package:flutter/cupertino.dart';
import 'package:practical_test/shared/utils/responsive_manager.dart';
import 'package:practical_test/shared/utils/textstyles/textstyles.dart';

class DetailsComponent extends StatelessWidget {
  final String title;
  final String body;
  const DetailsComponent({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$title :- ", style: text16w600Primary,),
        Text(body,),
        addVerticalSpace(2),
      ],
    );
  }
}
