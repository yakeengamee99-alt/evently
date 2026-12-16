import 'package:evently/core/data/firebase/auth_service.dart';
import 'package:evently/core/data/firebase/events_database.dart';
import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/extension/widget_extension.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/utils/dialog_utils.dart';
import 'package:evently/models/event_category.dart';
import 'package:evently/models/events.dart';
import 'package:evently/ui/widget/categories_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ManageEventScreens extends StatefulWidget {
  final Events? event;
  const ManageEventScreens({super.key, this.event});

  @override
  State<ManageEventScreens> createState() => _ManageEventScreensState();
}

class _ManageEventScreensState extends State<ManageEventScreens> {
  int index = 0;
  EventCategory selectedCategory = eventCategories.values.first;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime? currentDate;
  TimeOfDay? currentTime;
  bool isInitialized = false;

  bool get isEditMode => _activeEvent != null;
  Events? _activeEvent;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments;
      _activeEvent = widget.event ?? (args is Events ? args : null);

      if (_activeEvent != null) {
        titleController.text = _activeEvent!.title;
        descriptionController.text = _activeEvent!.description;
        currentDate = _activeEvent!.date;
        currentTime = TimeOfDay(
          hour: _activeEvent!.time.hour,
          minute: _activeEvent!.time.minute,
        );
        final categoriesList = eventCategories.values.toList();
        final foundIndex = categoriesList.indexWhere(
          (c) => c.id == _activeEvent!.category,
        );
        if (foundIndex != -1) {
          index = foundIndex;
          selectedCategory = categoriesList[foundIndex];
        }
      }
      isInitialized = true;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text(isEditMode ? "Edit event" : "Add Event")),
      body: ListView(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              provider.isDark
                  ? selectedCategory.imageDark
                  : selectedCategory.imageLight,
            ),
          ).paddingAll(16),
          CategoriesTabBar(
            categories: eventCategories.values.toList(),
            selectedItem: index,
            onClick: (newIndex) {
              setState(() {
                index = newIndex;
                selectedCategory = eventCategories.values.toList()[index];
              });
            },
          ),
          8.verticalSpacing,
          Text("Title", style: context.labelSmall).paddingHorizontal(16),
          8.verticalSpacing,
          TextFormField(
            controller: titleController,
            decoration: InputDecoration(hintText: "Enter title"),
          ).paddingHorizontal(16),
          8.verticalSpacing,
          Text("Description", style: context.labelSmall).paddingHorizontal(16),
          8.verticalSpacing,
          TextFormField(
            controller: descriptionController,
            maxLines: 5,
            decoration: InputDecoration(hintText: "Enter description"),
          ).paddingHorizontal(16),
          8.verticalSpacing,
          Row(
            children: [
              Icon(
                Icons.calendar_month_outlined,
                color: provider.appColors.primary,
              ),
              8.horizontalSpacing,
              Expanded(child: Text("Event Date", style: context.labelMedium)),
              TextButton(
                onPressed: () async {
                  DateTime? date = await showDatePicker(
                    context: context,
                    firstDate: DateTime.now().subtract(
                      const Duration(days: 365),
                    ),
                    initialDate: currentDate ?? DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  currentDate = date ?? currentDate;
                  setState(() {});
                },
                child: Text(
                  currentDate == null
                      ? "Select Date"
                      : DateFormat("MMM d, yyyy").format(currentDate!),
                ),
              ),
            ],
          ).paddingHorizontal(16),
          Row(
            children: [
              Icon(Icons.access_time, color: provider.appColors.primary),
              8.horizontalSpacing,
              Expanded(child: Text("Event Time", style: context.labelMedium)),
              TextButton(
                onPressed: () async {
                  TimeOfDay? time = await showTimePicker(
                    context: context,
                    initialTime: currentTime ?? TimeOfDay.now(),
                  );
                  currentTime = time ?? currentTime;
                  setState(() {});
                },
                child: Text(
                  currentTime == null
                      ? "Select Time"
                      : DateFormat("hh:mm a").format(
                          DateTime(
                            0,
                            0,
                            0,
                            currentTime!.hour,
                            currentTime!.minute,
                          ),
                        ),
                ),
              ),
            ],
          ).paddingHorizontal(16),
          16.verticalSpacing,
          FilledButton(
            onPressed: () async {
              if (currentDate == null ||
                  currentTime == null ||
                  titleController.text.isEmpty ||
                  descriptionController.text.isEmpty) {
                DialogUtils.showToast(
                  context,
                  "Please fill all fields, date, and time",
                );
                return;
              }
              DialogUtils.showAlertDialog(
                context,
                title: isEditMode ? "Update Event" : "Add Event",
                content: isEditMode
                    ? "Are you sure you want to update this event?"
                    : "Are you sure you want to add this event?",
                positiveActionTitle: "Ok",
                nagativeActionTitle: "No",
                posAction: () async {
                  try {
                    DialogUtils.showLoading(context);
                    final updatedTime = DateTime(
                      currentDate!.year,
                      currentDate!.month,
                      currentDate!.day,
                      currentTime!.hour,
                      currentTime!.minute,
                    );

                    if (isEditMode) {
                      final updatedEvent = Events(
                        _activeEvent!.id,
                        titleController.text,
                        descriptionController.text,
                        currentDate!,
                        updatedTime,
                        _activeEvent!.ownerId,
                        selectedCategory.id,
                        likes: _activeEvent!.likes,
                      );
                      await EventsDatabase.updateEvent(updatedEvent);
                      if (!context.mounted) return;
                      Navigator.pop(context); // close loading
                      DialogUtils.showToast(context, "Event Updated");
                      Navigator.pop(
                        context,
                        updatedEvent,
                      ); // return updated event
                    } else {
                      await EventsDatabase.addEvent(
                        Events(
                          "",
                          titleController.text,
                          descriptionController.text,
                          currentDate!,
                          updatedTime,
                          AuthService.userId,
                          selectedCategory.id,
                        ),
                      );
                      if (!context.mounted) return;
                      Navigator.pop(context);
                      DialogUtils.showToast(context, "Event Created");
                      Navigator.pop(context);
                    }
                  } catch (e) {
                    if (!context.mounted) return;
                    Navigator.pop(context);
                    DialogUtils.showToast(context, e.toString());
                  }
                },
              );
            },
            child: Text(isEditMode ? "Update event" : "Add Event"),
          ).paddingHorizontal(16),
          16.verticalSpacing,
        ],
      ),
    );
  }
}
