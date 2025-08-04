import 'package:enently/app_them.dart';
import 'package:enently/models/category_model.dart';
import 'package:enently/tabs/home/tab_item.dart';
import 'package:enently/widgets/default_elected_bottom.dart';
import 'package:enently/widgets/default_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EditEvent extends StatefulWidget {
  const EditEvent({super.key});

  static const String routeName = "EditEvent";

  @override
  State<EditEvent> createState() => _EditEventState();
}

class _EditEventState extends State<EditEvent> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    TextTheme textTheme = Theme.of(context).textTheme;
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
                "assets/images/Sport.png",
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
                ///لسه مخلصش
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.only(right: 8),
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                padding: EdgeInsets.only(left: 16),
                tabs: CategoryModel.categories
                    .map(
                      (Category) => TabItem(
                        label: Category.name,
                        icon: Category.icon,
                        isSelected: true,
                        ////
                        selectedBackgroundColor: App_Them.primary,
                        selectedForGroundColor: App_Them.white,
                        unSelectedForGroundColor: App_Them.white,
                      ),
                    )
                    .toList(),
              ),
            ),
          ),

          ///لسه مخلصش
          SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Title", style: textTheme.titleMedium),
                    SizedBox(height: 8),
                    DefaultTextFormField(
                      hintText: "",
                      prefixIconImageName: "EventTitle",
                      Controller: titleController,
                    ),
                    SizedBox(height: 8),
                    Text("Description", style: textTheme.titleMedium),
                    SizedBox(height: 8),
                    DefaultTextFormField(
                      hintText: "",
                      Controller: descriptionController,
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        SvgPicture.asset("assets/svg/calender.svg"),
                        SizedBox(width: 8),
                        Text("Event Date", style: textTheme.titleMedium),
                        Spacer(),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        SvgPicture.asset("assets/svg/EventTime.svg"),
                        SizedBox(width: 8),
                        Text("EventTime", style: textTheme.titleMedium),
                        Spacer(),
                      ],
                    ),
                    SizedBox(height: 16),
                    DefaultElectedBottom(
                      label: "Update Event",
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
