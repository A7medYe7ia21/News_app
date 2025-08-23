import 'package:flutter/material.dart';
import 'package:news_app/app_theme.dart';
import 'package:news_app/models/newsresponce/article.dart';

import 'package:timeago/timeago.dart' as timeago;

class NewsItem extends StatelessWidget {
  Article article;
  NewsItem(this.article);

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.white),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              article.urlToImage ??
                  "https://commons.wikimedia.org/wiki/File:No_Image_Available.jpg",
              width: double.infinity,
              height: MediaQuery.sizeOf(context).height * 0.25,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height: 10),
          Text(article.title!, style: textTheme.titleMedium),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("By : ${article.source!.name}", style: textTheme.labelSmall),

              Text(
                timeago.format(DateTime.parse(article.publishedAt!)),
                style: textTheme.labelSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
