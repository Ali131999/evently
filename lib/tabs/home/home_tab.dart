import 'package:enently/models/event_model.dart';
import 'package:enently/tabs/home/home_header.dart';
import 'package:enently/widgets/event_item.dart';
import 'package:enently/widgets/firebase_service.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatefulWidget {
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  List<EventModel> events = [];

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      getEvent();
    }

    return Container(
      child: Column(
        children: [
          HomeHeader(),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              itemBuilder: (_, index) => EventItem(event: events[index]),
              separatorBuilder: (_, index) => SizedBox(height: 16),
              itemCount: events.length,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> getEvent() async {
    events = await FirebaseService.getEvents();
    setState(() {});
  }
}
