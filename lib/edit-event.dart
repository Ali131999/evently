import 'package:enently/app_them.dart';
import 'package:enently/home_screen.dart';
import 'package:enently/models/category_model.dart';
import 'package:enently/models/event_model.dart';
import 'package:enently/tabs/home/tab_item.dart';
import 'package:enently/widgets/default_elected_bottom.dart';
import 'package:enently/widgets/default_text_form_field.dart';
import 'package:enently/widgets/firebase_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class EditEvent extends StatefulWidget {
  EditEvent({super.key});

  static const String routeName = "EditEvent";

  @override
  State<EditEvent> createState() => _EditEventState();
}

class _EditEventState extends State<EditEvent> {
  CategoryModel selectedCategory = CategoryModel.categories.first;
  late EventModel event;
  int currentIndex = 0;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  late DateTime selectedDate;
  late TimeOfDay selectedTime;
  DateFormat dateFormat = DateFormat("d/m/yyyy");
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    event = ModalRoute
        .of(context)!
        .settings
        .arguments as EventModel;
    titleController.text = event.title;
    descriptionController.text = event.description;
    selectedCategory = CategoryModel.categories.firstWhere(
          (category) => category.imageName == event.category.imageName,
    );
    selectedDate = DateTime(
      event.dateTime.year,
      event.dateTime.month,
      event.dateTime.day,

    );
    selectedTime = TimeOfDay(
      hour: event.dateTime.hour,
      minute: event.dateTime.minute,
    );
    // event.dateTime = DateTime(
    //   selectedDate!.year,
    //   selectedDate!.month,
    //   selectedDate!.day,
    //   selectedTime!.hour,
    //   selectedTime!.minute,
    // );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery
        .sizeOf(context)
        .width;
    var height = MediaQuery
        .sizeOf(context)
        .height;
    TextTheme textTheme = Theme
        .of(context)
        .textTheme;
    return Scaffold(
      appBar: AppBar(title: Text("Edit Event")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "${selectedCategory.imageName}",
                width: double.infinity,
                height: height * 0.18,
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(height: 16),
          DefaultTabController(
            length: CategoryModel.categories.length,
            child: Container(
              margin: EdgeInsets.only(left: 16),
              child: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.only(right: 8),
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                padding: EdgeInsets.only(left: 16),
                tabs: CategoryModel.categories
                    .map(
                      (Category) =>
                      TabItem(
                        label: Category.name,
                        icon: Category.icon,
                        isSelected:
                        currentIndex ==
                            CategoryModel.categories.indexOf(Category),
                        selectedBackgroundColor: App_Them.primary,
                        selectedForGroundColor: App_Them.white,
                        unSelectedForGroundColor: App_Them.primary,
                      ),
                )
                    .toList(),
                onTap: (index) {
                  if (currentIndex == index) return;
                  currentIndex = index;
                  selectedCategory = CategoryModel.categories[index];
                  setState(() {});
                },
              ),
            ),
          ),

          ///لسه مخلصش
          SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Form(
                  // key: Key(form),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Title", style: textTheme.titleMedium),
                      SizedBox(height: 8),
                      DefaultTextFormField(
                        hintText: "",
                        prefixIconImageName: "EventTitle",
                        Controller: titleController, //////////// ,
                      ),
                      SizedBox(height: 8),
                      Text("Description", style: textTheme.titleMedium),
                      SizedBox(height: 8),
                      DefaultTextFormField(
                        hintText: "",
                        Controller: descriptionController, /////////////////,
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          SvgPicture.asset("assets/svg/calender.svg"),
                          SizedBox(width: 8),
                          Text("Event Date", style: textTheme.titleMedium),
                          Spacer(), /////////////
                          InkWell(
                            onTap: () async {
                              DateTime? date = await showDatePicker(
                                context: context,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(
                                    Duration(days: 365)),
                                initialEntryMode: DatePickerEntryMode
                                    .calendarOnly,
                              );
                              if (date != null) {
                                selectedDate = date;
                                setState(() {});
                              }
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
                          Text("EventTime", style: textTheme.titleMedium),
                          Spacer(), /////////////
                          InkWell(
                            onTap: () async {
                              TimeOfDay? time = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.now(),
                              );
                              if (time != null) {
                                selectedTime = time;
                                setState(() {});
                              }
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
                      SizedBox(height: 16),
                      DefaultElectedBottom(
                        label: "Update Event",
                        onPressed: () {
                          if (selectedDate != null && selectedTime != null) {
                            event.dateTime = DateTime(
                              selectedDate.year,
                              selectedDate.month,
                              selectedDate.day,
                              selectedTime.hour,
                              selectedTime.minute,
                            );
                          }
                          event.title = titleController.text;
                          event.description = descriptionController.text;
                          event.category = selectedCategory;
                          ///
                          FirebaseService.editEvent(event);
                          Navigator.of(context).pushReplacementNamed(HomeScreen
                              .routeName);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
