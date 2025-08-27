import 'package:flutter/material.dart';
import 'package:news_app/app_theme.dart';
import 'package:news_app/models/newsresponce/article.dart';
import 'package:news_app/drawer/news_detalis_drawer.dart';
import 'package:news_app/drawer/news_detalis_drawer.dart';

class NewsDetalisScreen extends StatelessWidget {
  late Article article;
  NewsDetalisScreen({required this.article});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        iconTheme: IconThemeData(color: AppTheme.black),
        title: Text(
          article.source?.name ?? "No Source",
          style: textTheme.titleLarge?.copyWith(
            color: AppTheme.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      drawer: NewsDetalisDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                article.title ?? "No Title",
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.black,
                ),
              ),
              SizedBox(height: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (article.author != null && article.author!.isNotEmpty)
                    Text(
                      "By ${article.author}",
                      style: textTheme.labelMedium?.copyWith(
                        color: Colors.blue,
                      ),
                    ),
                  if (article.author != null && article.author!.isNotEmpty)
                    SizedBox(height: 10),
                  if (article.publishedAt != null)
                    Text(
                      article.publishedAt!,
                      style: textTheme.labelMedium?.copyWith(
                        color: AppTheme.grey,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  article.urlToImage ??
                      "https://commons.wikimedia.org/wiki/File:No_Image_Available.jpg",
                  width: double.infinity,
                  height: screenSize.height * 0.25,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[300],
                    height: screenSize.height * 0.25,
                    child: Center(child: Icon(Icons.broken_image, size: 48)),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Text(
                article.description ??
                    article.content ??
                    "No details available.",
                style: textTheme.bodyLarge?.copyWith(color: AppTheme.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
