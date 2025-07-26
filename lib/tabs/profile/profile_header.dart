import 'package:enently/app_them.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.only(left: 16, bottom: 16),
      decoration: BoxDecoration(
        color: App_Them.primary,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(64)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Image.asset(
              "assets/images/Rectangle 76.png",
              height: height * 0.16,
              fit: BoxFit.fill,
            ),
            SizedBox(width: width * 0.06),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("John Safwat", style: textTheme.headlineSmall),
                Text(
                  "johnsafwat.route@gmail.com",
                  style: textTheme.titleMedium!.copyWith(color: App_Them.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
