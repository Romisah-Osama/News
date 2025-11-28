import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/core/Api/model/news_response.dart';
import 'package:news/core/Extension/extension.dart';

import '../../../core/theme/app_colors.dart';

class NewsDetailsScreen extends StatelessWidget {
  final Articles articles;
  const NewsDetailsScreen({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.black),
        centerTitle: false,
        title: Text(articles.source!.name??'',style: context.appTextTheme.titleMedium,),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(articles.description??'',style: context.appTextTheme.titleMedium,),
              SizedBox(height: 10,),
              Text(articles.title??'',style: context.appTextTheme.headlineSmall,),
              SizedBox(height: 15,),
              Row(
                children: [
                  Text('By ',style: context.appTextTheme.headlineSmall),
                  Text(articles.author??'',style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 14,
                      fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                    decorationColor:Colors.blueAccent,
                  ),),
                ],
              ),
              Text(articles.publishedAt??'',style: context.appTextTheme.headlineSmall,),
              SizedBox(height: 25,),
              ClipRRect(
                child: CachedNetworkImage( imageUrl: articles.urlToImage ?? '',fit: BoxFit.fill,height: 220,width: double.infinity,),
                borderRadius: BorderRadius.circular(8),
              ),
              SizedBox(height: 8,),
              Text(articles.content??'',style: context.appTextTheme.titleMedium,),
          
            ],
          ),
        ),
      ),
    );
  }
}
