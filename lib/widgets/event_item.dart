import 'package:enently/app_them.dart';
import 'package:enently/event_details.dart';
import 'package:flutter/material.dart';

class EventItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.sizeOf(context);
    TextTheme textTheme = Theme.of(context).textTheme;

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            "assets/images/Sport.png",
            height: screenSize.height * 0.24,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        Container(
          margin: EdgeInsets.all(8),
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: App_Them.white,
          ),
          child: Column(
            children: [
              Text(
                "21",
                style: textTheme.titleLarge!.copyWith(
                  color: App_Them.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Nov",
                style: textTheme.titleSmall!.copyWith(
                  color: App_Them.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 8,
          left: 8,
          right: 8,
          child: Container(
            margin: EdgeInsets.all(8),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: App_Them.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "Meeting for Updating The Development Method"
                    " Meeting for Updating The Development Method"
                    " Meeting for Updating The Development Method"
                    " Meeting for Updating The Development Method",
                    style: textTheme.titleSmall!.copyWith(
                      color: App_Them.black,
                      fontWeight: FontWeight.bold,
                    ),

                    /// بيخلي التيكست اخره سطر واحد
                    maxLines: 1,

                    ///بيضع ثلالث نقط... بيعبر بيهم ان الالسطر مش مكمل للتيكس
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 8),
                InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(EventDetails.routeName);
                  },
                  child: Icon(
                    Icons.favorite,
                    size: 24,
                    color: App_Them.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
