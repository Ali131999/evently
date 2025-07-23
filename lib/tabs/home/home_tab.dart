import 'package:enently/tabs/home/home_header.dart';
import 'package:enently/widgets/event_item.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          HomeHeader(),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              itemBuilder: (_, index) => EventItem(),
              separatorBuilder: (_, index) => SizedBox(height: 16),
              itemCount: 20,
            ),
          ),
        ],
      ),
    );
  }
}
