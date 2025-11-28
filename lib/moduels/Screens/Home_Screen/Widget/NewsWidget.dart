
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/core/Extension/extension.dart';

import '../../../../core/Api/model/news_response.dart';
import '../../../../core/theme/app_colors.dart';

class NewsWidget extends StatelessWidget {
  const NewsWidget({
    super.key,
    required this.articles, required this.onTap,
  });

  final Articles articles;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.white),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: CachedNetworkImage(
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                imageUrl: articles.urlToImage ?? "",
                errorWidget: (context, error, stackTrace) => SizedBox(height: 200,),
                placeholder: (context, url) => Center(child: CircularProgressIndicator(),),
              ),
            ),
            SizedBox(height: 10),
            Text(
              articles.title ?? '',
              style: context.appTextTheme.bodyMedium,
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  'By : ${articles.author ?? ''}',
                  style: context.appTextTheme.headlineSmall,
                ),
                Spacer(),
                Text(
                  articles.publishedAt?.substring(0, 10) ?? '',
                  style: context.appTextTheme.headlineSmall,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
