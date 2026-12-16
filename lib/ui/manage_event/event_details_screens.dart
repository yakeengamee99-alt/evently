import 'package:evently/core/data/firebase/auth_service.dart';
import 'package:evently/core/data/firebase/events_database.dart';
import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/extension/widget_extension.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/utils/dialog_utils.dart';
import 'package:evently/models/event_category.dart';
import 'package:evently/models/events.dart';
import 'package:evently/ui/manage_event/manage_event_screens.dart';
import 'package:flutter/material.dart';
import 'package:icon_plus/icon_plus.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatefulWidget {
  final Events event;
  const EventDetailsScreen({super.key, required this.event});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late Events currentEvent;

  @override
  void initState() {
    super.initState();
    currentEvent = widget.event;
  }

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    final category =
        eventCategories[currentEvent.category] ?? eventCategories.values.first;
    final isOwner = currentEvent.ownerId == AuthService.userId;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Event details"),
        centerTitle: true,
        actions: [
          if (isOwner) ...[
            IconButton(
              onPressed: () async {
                final result = await Navigator.push<Events>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ManageEventScreens(event: currentEvent),
                  ),
                );
                if (result != null && mounted) {
                  setState(() {
                    currentEvent = result;
                  });
                }
              },
              icon: Icon(
                Iconsax.edit_2_outline,
                color: provider.appColors.primary,
              ),
            ),
            IconButton(
              onPressed: () {
                DialogUtils.showAlertDialog(
                  context,
                  title: "Delete Event",
                  content: "Are you sure you want to delete this event?",
                  positiveActionTitle: "Delete",
                  nagativeActionTitle: "Cancel",
                  posAction: () async {
                    try {
                      DialogUtils.showLoading(context);
                      await EventsDatabase.deleteEvent(currentEvent.id);
                      if (!context.mounted) return;
                      Navigator.pop(context); // close loading
                      DialogUtils.showToast(context, "Event Deleted");
                      Navigator.pop(context); // back to home
                    } catch (e) {
                      if (!context.mounted) return;
                      Navigator.pop(context);
                      DialogUtils.showToast(context, e.toString());
                    }
                  },
                );
              },
              icon: const Icon(Iconsax.trash_outline, color: Colors.red),
            ),
          ],
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: provider.appColors.stroke, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                provider.isDark ? category.imageDark : category.imageLight,
                fit: BoxFit.cover,
              ),
            ),
          ),
          16.verticalSpacing,
          Text(
            currentEvent.title,
            style: context.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          16.verticalSpacing,
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: provider.appColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: provider.appColors.stroke, width: 1),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: provider.appColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Iconsax.calendar_1_outline,
                    color: provider.appColors.primary,
                  ),
                ),
                12.horizontalSpacing,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat("d MMMM").format(currentEvent.date),
                      style: context.labelMedium?.copyWith(
                        color: provider.appColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    4.verticalSpacing,
                    Text(
                      DateFormat("hh:mm a").format(currentEvent.time),
                      style: context.labelSmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          16.verticalSpacing,
          Text("Description", style: context.labelMedium),
          8.verticalSpacing,
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: provider.appColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: provider.appColors.stroke, width: 1),
            ),
            child: Text(currentEvent.description, style: context.bodyMedium),
          ),
        ],
      ),
    );
  }
}
