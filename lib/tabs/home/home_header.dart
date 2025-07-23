import 'package:enently/app_them.dart';
import 'package:enently/models/category_model.dart';
import 'package:enently/tabs/home/tab_item.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatefulWidget {
  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.only(left: 16, bottom: 16),
      decoration: BoxDecoration(
        color: App_Them.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome Back ✨", style: textTheme.titleSmall),
            Text("John Safwat", style: textTheme.headlineSmall),
            SizedBox(height: 16),
            DefaultTabController(
              length: CategoryModel.categories.length + 1,
              child: TabBar(
                isScrollable: true,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.only(right: 10),
                onTap: (index) {
                  if (currentIndex == index) return;
                  currentIndex = index;
                  setState(() {});
                },
                tabs: [
                  TabItem(
                    label: " All",
                    icon: Icons.ac_unit_rounded,
                    isSelected: currentIndex == 0,
                    selectedBackgroundColor: App_Them.white,
                    selectedForGroundColor: App_Them.primary,
                    unSelectedForGroundColor: App_Them.white,
                  ),
                  ...CategoryModel.categories.map(
                    ///معنى ال...هي ان كل اللي في الماب فرغه في الليست الحديده
                    (category) => TabItem(
                      label: category.name,
                      icon: category.icon,
                      isSelected:
                          currentIndex ==
                          CategoryModel.categories.indexOf(category) + 1,
                      selectedBackgroundColor: App_Them.white,
                      selectedForGroundColor: App_Them.primary,
                      unSelectedForGroundColor: App_Them.white,
                    ),
                  ),
                ],
                // [

                //   TabItem(
                //     label: "Sport",
                //     icon: Icons.motorcycle,
                //     isSelected: false,
                //     selectedBackgroundColor: App_Them.white,
                //     selectedForGroundColor: App_Them.primary,
                //     unSelectedForGroundColor: App_Them.white,
                //   ),
                //   TabItem(
                //     label: "Birthday",
                //     icon: Icons.cake,
                //     isSelected: false,
                //     selectedBackgroundColor: App_Them.white,
                //     selectedForGroundColor: App_Them.primary,
                //     unSelectedForGroundColor: App_Them.white,
                //   ),
                //   TabItem(
                //     label: "Meeting",
                //     icon: Icons.meeting_room_outlined,
                //     isSelected: false,
                //     selectedBackgroundColor: App_Them.white,
                //     selectedForGroundColor: App_Them.primary,
                //     unSelectedForGroundColor: App_Them.white,
                //   ),
                // ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
