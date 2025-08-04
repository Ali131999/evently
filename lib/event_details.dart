import 'package:enently/app_them.dart';
import 'package:enently/edit-event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EventDetails extends StatelessWidget {
  const EventDetails({super.key});

  static const String routeName = "eventDetails";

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
            onPressed: () {},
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
                  "assets/images/Sport.png",
                  width: double.infinity,
                  height: height * 0.18,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "We Are Going To Play Football",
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
                          "21 November 2024 ",
                          style: textTheme.titleMedium!.copyWith(
                            color: App_Them.primary,
                          ),
                        ),
                        Text("12:12PM", style: textTheme.titleMedium),
                      ],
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
              SizedBox(height: 16),
              Text(
                "Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada nisi quis  feugiat.",
                style: textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
