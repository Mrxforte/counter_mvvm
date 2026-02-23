import 'package:flutter/material.dart';
import 'package:movie_app/constants/app_colors.dart';
import 'package:movie_app/constants/app_strings.dart';

class GenresListWidget extends StatelessWidget {
  const GenresListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 20,
      spacing: 10,
      children: List.generate(
        AppStrings.genresStrings.length,
        (index) => MyChipWidget(title: AppStrings.genresStrings[index]),
      ),
    );
  }
}

class MyChipWidget extends StatelessWidget {
  const MyChipWidget({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.cyanColor),
      ),
      child: Text(title),
    );
  }
}
