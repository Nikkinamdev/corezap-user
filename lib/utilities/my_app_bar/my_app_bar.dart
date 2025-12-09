import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? leadingWidget;
  final Widget? titleWidget;
  final Widget? subtitleWidget;
  final Widget? actionsWidget;
  final Color? titleColor;
  final String? titleText;
  final double? titleSize;
  final Color? appbarbackgroundColor;

  const MyAppBar({
    super.key,
    this.leadingWidget,
    this.titleWidget,
    this.subtitleWidget,
    this.actionsWidget,
    this.titleColor,
    this.titleText,
    this.titleSize,
    this.appbarbackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: 0,

      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (leadingWidget != null) leadingWidget!,

          if (titleWidget != null) ...[
            // const SizedBox(width: 8),
            titleWidget!,
          ],
          if (subtitleWidget != null) ...[
            // const SizedBox(width: 6),
            subtitleWidget!,
          ],
          Spacer(),
          if (actionsWidget != null) actionsWidget!,
        ],
      ),
      backgroundColor: appbarbackgroundColor,
      elevation: 1,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
