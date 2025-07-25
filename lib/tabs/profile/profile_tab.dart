import 'package:enently/app_them.dart';
import 'package:enently/tabs/profile/profile_header.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  List<Language> languages = [
    Language(name: "العربيه", code: "Ar"),
    Language(name: "English", code: "En"),
  ];

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileHeader(),
        SizedBox(height: height * 0.03),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Language",
                style: textTheme.titleLarge!.copyWith(
                  color: App_Them.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: height * 0.02),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: App_Them.primary),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: DropdownButton(
                  value: "En",
                  items: languages
                      .map(
                        (language) => DropdownMenuItem(
                          value: language.code,
                          child: Text(
                            language.name,
                            style: textTheme.titleLarge!.copyWith(
                              fontWeight: FontWeight.bold,
                              color: App_Them.primary,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {},
                  borderRadius: BorderRadius.circular(16),
                  isExpanded: true,
                  iconEnabledColor: App_Them.primary,
                ),
              ),
              SizedBox(height: height * 0.01),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Dark Theme",
                    style: textTheme.titleLarge!.copyWith(
                      color: App_Them.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Switch(
                    value: true,
                    onChanged: (value) {},
                    activeTrackColor: App_Them.primary,
                    activeColor: App_Them.white,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class Language {
  String name;
  String code;

  Language({required this.name, required this.code});
}
