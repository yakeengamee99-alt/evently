import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/data/firebase/events_database.dart';
import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/extension/widget_extension.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/models/event_category.dart';
import 'package:evently/models/events.dart';
import 'package:evently/ui/home/tabs/home/widget/header_widget.dart';

import 'package:evently/ui/manage_event/event_details_screens.dart';
import 'package:evently/ui/widget/categories_tab_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:icon_plus/icon_plus.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  List<EventCategory> categories = [
    EventCategory("All", " الكل", "All", "", "", Iconsax.category_bold),
    ...eventCategories.values,
  ];
  int selectedItem = 0;

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return SafeArea(
      child: Column(
        children: [
          HeaderWidget(),
          CategoriesTabBar(
            categories: categories,
            selectedItem: selectedItem,
            onClick: (index) {
              setState(() {
                selectedItem = index;
              });
            },
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Events>>(
              stream: EventsDatabase.getAllEventsStream(
                categories[selectedItem].id,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                } else {
                  List<Events> events =
                      snapshot.data?.docs.map((e) => e.data()).toList() ?? [];
                  if (events.isEmpty) {
                    return Center(child: Text("No Events Avaliable"));
                  } else {
                    return ListView.separated(
                      padding: EdgeInsets.all(16),
                      itemBuilder: (_, index) => InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  EventDetailsScreen(event: events[index]),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                provider.isDark
                                    ? eventCategories[events[index].category]!
                                          .imageDark
                                    : eventCategories[events[index].category]!
                                          .imageLight,
                              ),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              width: 1,
                              color: provider.appColors.stroke,
                            ),
                          ),
                          child: AspectRatio(
                            aspectRatio: 312 / 170,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: provider.appColors.surface,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      width: 1,
                                      color: provider.appColors.stroke,
                                    ),
                                  ),
                                  child: Text(
                                    DateFormat(
                                      "d MMM",
                                    ).format(events[index].date),
                                    style: context.labelMedium,
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: provider.appColors.surface,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      width: 1,
                                      color: provider.appColors.stroke,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          events[index].title,
                                          style: context.labelMedium,
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          EventsDatabase.toggleEventLike(
                                            events[index],
                                          );
                                        },
                                        child: Icon(
                                          events[index].likes.contains(
                                                FirebaseAuth
                                                    .instance
                                                    .currentUser
                                                    ?.uid,
                                              )
                                              ? Iconsax.heart_bold
                                              : Iconsax.heart_outline,
                                          color: provider.appColors.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      separatorBuilder: (_, _) => 16.verticalSpacing,
                      itemCount: events.length,
                    );
                  }
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
