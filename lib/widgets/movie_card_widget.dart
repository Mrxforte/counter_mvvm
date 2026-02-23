import 'package:flutter/material.dart';
import 'package:movie_app/constants/app_colors.dart';
import 'package:movie_app/constants/app_icons.dart';
import 'package:movie_app/constants/app_images.dart';
import 'package:movie_app/constants/app_strings.dart';
import 'package:movie_app/widgets/favorite_button_widget.dart';
import 'package:movie_app/widgets/genres_list_widget.dart';

class MovieCardWidget extends StatelessWidget {
  const MovieCardWidget({
    super.key,
    this.imageHeight,
    this.imageWidgth,
    this.imageUrl,
  });
  final double? imageHeight;
  final double? imageWidgth;
  final String? imageUrl;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Material(
      child: SizedBox(
        width: size.width,
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: Row(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                AppImages.movieImage,
                width: size.width * 0.3,
                height: size.height * 0.2,
              ),
              Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.appNameString,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w400),
                  ),
                  Row(
                    spacing: 10,
                    children: [
                      Icon(AppIcons.starIcon, color: AppColors.yellowColor),
                      Text("8/10"),
                    ],
                  ),
                  GenresListWidget(),
                  Row(
                    spacing: 10,
                    children: [
                      Icon(AppIcons.watchLaterIcon, color: AppColors.cyanColor),
                      Text("pub date"),
                    ],
                  ),
                ],
              ),
              Spacer(),
              FavoriteButtonWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
