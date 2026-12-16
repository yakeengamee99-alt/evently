import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/models/event_category.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategoriesTabBar extends StatelessWidget {
  final List<EventCategory> categories;
  final int selectedItem;
  final void Function(int) onClick;

  const CategoriesTabBar({
    super.key,
    required this.categories,
    required this.selectedItem,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return DefaultTabController(
      length: categories.length,
      initialIndex: selectedItem,
      child: TabBar(
        onTap: onClick,
        padding: const EdgeInsets.symmetric(horizontal: 2),
        tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        indicatorWeight: 4,
        indicatorPadding: EdgeInsets.zero,
        labelPadding: EdgeInsets.zero,
        isScrollable: true,
        indicatorColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        tabs: categories.map((category) {
          bool isSelected = selectedItem == categories.indexOf(category);
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              // في حالة عدم التحديد: أبيض (inputs) في اللايت، وكحلي (inputs) في الدارك
              color: isSelected
                  ? provider.appColors.primary
                  : provider.appColors.inputs,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? provider.appColors.primary
                    : provider.appColors.stroke,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  category.icon,
                  // في حالة عدم التحديد: أزرق (primary) في اللايت، وأزرق فاتح في الدارك
                  color: isSelected
                      ? provider.appColors.onPrimary
                      : provider.appColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  Localizations.localeOf(context).languageCode == 'ar'
                      ? category.nameAr
                      : category.nameEn,
                  style: context.labelMedium!.copyWith(
                    // في حالة عدم التحديد: أسود (onSurface) في اللايت، وأبيض في الدارك
                    color: isSelected
                        ? provider.appColors.onPrimary
                        : provider.appColors.onSurface,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
