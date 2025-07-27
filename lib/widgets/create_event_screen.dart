import 'package:enently/app_them.dart';
import 'package:enently/models/category_model.dart';
import 'package:enently/tabs/home/tab_item.dart';
import 'package:enently/widgets/default_elected_bottom.dart';
import 'package:enently/widgets/default_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CreateEventScreen extends StatefulWidget {
  static const String routName = "CreateEventScreen";

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme
        .of(context)
        .textTheme;
    var height = MediaQuery
        .of(context)
        .size
        .height;
    return Scaffold(
      appBar: AppBar(title: Text("Create Event")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/images/book_club_black.png",
                width: double.infinity,
                height: height * 0.23,
                fit: BoxFit.fill,
              ),
            ),
          ),
          DefaultTabController(
            length: CategoryModel.categories.length,
            child: TabBar(
              isScrollable: true,
              dividerColor: Colors.transparent,
              indicatorColor: Colors.transparent,
              tabAlignment: TabAlignment.start,
              labelPadding: EdgeInsets.only(right: 10),
              padding: EdgeInsets.only(left: 16),
              tabs: CategoryModel.categories
                  .map(
                    (Category) =>
                    TabItem(
                      label: Category.name,
                      icon: Category.icon,
                      isSelected: false,
                      selectedBackgroundColor: App_Them.white,
                      selectedForGroundColor: App_Them.primary,
                      unSelectedForGroundColor: App_Them.primary,
                    ),
              )
                  .toList(),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Title", style: textTheme.titleMedium),
                  SizedBox(height: 8),
                  DefaultTextFormField(
                    hintText: "Event Title",
                    prefixIconImageName: "EventTitle",
                    Controller: titleController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Title can not be empty";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  Text("Description", style: textTheme.titleMedium),
                  SizedBox(height: 8),
                  DefaultTextFormField(
                    hintText: "Event Description",
                    Controller: descriptionController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Description can not be empty";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      SvgPicture.asset("assets/svg/calender.svg"),
                      SizedBox(width: 8),
                      Text("Event Date", style: textTheme.titleMedium),
                      Spacer(),
                      InkWell(
                        onTap: () async {
                          DateTime?date = await showDatePicker(context: context,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(Duration(days: 365)),
                              initialEntryMode: DatePickerEntryMode.calendarOnly
                          );
                        },
                        child: Text(
                          "Choose Date",
                          style: textTheme.titleMedium!.copyWith(
                            color: App_Them.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      SvgPicture.asset("assets/svg/EventTime.svg"),
                      SizedBox(width: 8),
                      Text("Event Time", style: textTheme.titleMedium),
                      Spacer(),
                      InkWell(
                        onTap: () async {
                          TimeOfDay?time = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),);
                        },
                        child: Text(
                          "Choose Time",
                          style: textTheme.titleMedium!.copyWith(
                            color: App_Them.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  DefaultElectedBottom(label: "Add Event", onPressed: () {}),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void CreateEvent() {
    if (formKey.currentState!.validate()) {}
  }
}
