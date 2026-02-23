import 'package:flutter/material.dart';
import 'package:movie_app/constants/app_colors.dart';
import 'package:movie_app/constants/app_icons.dart';
import 'package:movie_app/constants/app_strings.dart';
import 'package:movie_app/widgets/movie_card_widget.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(AppStrings.moviesString.toUpperCase()),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(AppIcons.darkIcon)),
          IconButton(
            onPressed: () {},
            icon: Icon(AppIcons.favoriteIcon, color: AppColors.redColor),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        child: ListView.separated(
          itemBuilder: (context, index) {
            return MovieCardWidget();
          },
          itemCount: 100,
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(height: 10);
          },
        ),
      ),
    );
  }
}
