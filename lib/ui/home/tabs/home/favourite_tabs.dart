import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/data/firebase/events_database.dart';
import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/extension/widget_extension.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/models/event_category.dart';
import 'package:evently/models/events.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:icon_plus/icon_plus.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class FavouriteTabs extends StatefulWidget {
  const FavouriteTabs({super.key});

  @override
  State<FavouriteTabs> createState() => _FavouriteTabsState();
}

class _FavouriteTabsState extends State<FavouriteTabs> {
  String query = "";
  Timer? timer;
  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextFormField(
              onChanged: (input) {
                if (timer != null) {
                  timer?.cancel();
                }

                timer = Timer(Duration(milliseconds: 500), () {
                  setState(() {
                    query = input;
                  });
                });
              },
              decoration: InputDecoration(
                hint: Text("Search for events..."),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Events>>(
              stream: EventsDatabase.getFavouriteEventStream(query),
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
                      itemBuilder: (_, index) => Container(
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
                            fit: .cover,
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
                            crossAxisAlignment: .start,
                            mainAxisAlignment: .spaceBetween,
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
                                        Iconsax.heart_bold, // قلب مليان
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
