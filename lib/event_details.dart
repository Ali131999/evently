import 'package:enently/app_them.dart';
import 'package:enently/edit-event.dart';
import 'package:enently/models/event_model.dart';
import 'package:enently/widgets/create_event_screen.dart';
import 'package:enently/widgets/firebase_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class EventDetails extends StatefulWidget {
  EventModel event;

  EventDetails({super.key, required this.event});

  static const String routeName = "eventDetails";

  @override
  State<EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<EventDetails> {
  DateFormat dateFormat = DateFormat("d/m/yyyy");

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text("Event Details"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(EditEvent.routeName);
            },
            icon: SvgPicture.asset("assets/svg/edit-pen.svg"),
          ),
          IconButton(
            onPressed: () async {
              await FirebaseService.deleteEvent(widget.event);
              Navigator.of(context).pop();
              setState(() {});
            },
            icon: SvgPicture.asset("assets/svg/delete.svg"),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  widget.event.category.imageName,
                  width: double.infinity,
                  height: height * 0.18,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(height: 16),
              Text(
                widget.event.title,
                style: textTheme.titleMedium!.copyWith(
                  color: App_Them.primary,
                  fontSize: 24,
                ),
                textAlign: TextAlign.start,
              ),
              SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: App_Them.primary),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  children: [
                    Column(
                      children: [
                        SvgPicture.asset(
                          "assets/svg/date-show.svg",
                          width: width * 0.06,
                          height: height * 0.06,
                          fit: BoxFit.fill,
                        ),
                      ],
                    ),
                    SizedBox(width: width * 0.04),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${widget.event.dateTime.month}",
                          style: textTheme.titleMedium!.copyWith(
                            color: App_Them.primary,
                          ),
                        ),
                        Text(
                          "${widget.event.dateTime.minute}",
                          style: textTheme.titleMedium,
                        )],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: App_Them.primary),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  children: [
                    Column(
                      children: [
                        SvgPicture.asset(
                          "assets/svg/location-filed.svg",
                          width: width * 0.06,
                          height: height * 0.06,
                          fit: BoxFit.fill,
                        ),
                      ],
                    ),
                    SizedBox(width: width * 0.04),
                    Text(
                      "Cairo , Egypt ",
                      style: textTheme.titleMedium!.copyWith(
                        color: App_Them.primary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Text("Description", style: textTheme.titleMedium),
              SizedBox(height: 16),,
              Text("${widget.event.description}", style: textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}
