import 'package:enently/widgets/default_text_form_field.dart';
import 'package:enently/widgets/event_item.dart';
import 'package:flutter/material.dart';

class LoveTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            DefaultTextFormField(
              hintText: "Search for Event",
              prefixIconImageName: "Searsh",
              onChange: (query) {},
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemBuilder: (_, index) => EventItem(),
                separatorBuilder: (_, index) => SizedBox(height: 16),
                itemCount: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
