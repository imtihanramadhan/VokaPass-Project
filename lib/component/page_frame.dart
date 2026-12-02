import 'package:flutter/material.dart';

import '../routes.dart';
import 'app_theme.dart';
import 'bottom_navigation.dart';

class VokaPage extends StatelessWidget {
  const VokaPage({
    super.key,
    required this.title,
    required this.child,
    this.showBack = true,
    this.showNavigation = false,
    this.selectedPath = Routes.home,
    this.leading,
    this.action,
  });

  final String title;
  final Widget child;
  final bool showBack;
  final bool showNavigation;
  final String selectedPath;
  final Widget? leading;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.canvas,
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, bounds) => Center(
          child: SizedBox(
            width: bounds.maxWidth < 440 ? bounds.maxWidth : 440,
            height: bounds.maxHeight,
            child: Material(
              color: Colors.white,
              child: Column(
                children: [
                  if (title.isNotEmpty ||
                      showBack ||
                      leading != null ||
                      action != null)
                    _PageHeader(
                      title,
                      showBack: showBack,
                      leading: leading,
                      action: action,
                    ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.pageHorizontal,
                        AppSpacing.pageTop,
                        AppSpacing.pageHorizontal,
                        AppSpacing.pageBottom,
                      ),
                      child: child,
                    ),
                  ),
                  if (showNavigation)
                    VokaBottomNavigation(selectedPath: selectedPath),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _PageHeader extends StatelessWidget {
  const _PageHeader(
    this.title, {
    required this.showBack,
    this.leading,
    this.action,
  });

  final String title;
  final bool showBack;
  final Widget? leading;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Container(
    height: 64,
    padding: const EdgeInsets.symmetric(horizontal: 18),
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(bottom: BorderSide(color: AppColors.border)),
    ),
    child: Row(
      children: [
        if (leading != null)
          leading!
        else if (showBack)
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 34),
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back_rounded, size: 20),
          ),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        ?action,
      ],
    ),
  );
}
