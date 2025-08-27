import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:news_app/api/api_service.dart';
import 'package:news_app/app_theme.dart';
import 'package:news_app/main.dart';
import 'package:news_app/models/newsresponce/article.dart';
import 'package:news_app/models/sources_response/source.dart';
import 'package:news_app/models/sources_response/sources_response.dart';
import 'package:news_app/news/news_detalis_screen.dart';

import 'package:news_app/news/news_item.dart';
import 'package:news_app/news/tab_item.dart';
import 'package:news_app/widgets/error_indicator.dart';
import 'package:news_app/widgets/loading_indicator.dart';

class NewsView extends StatefulWidget {
  String categoryId;
  NewsView({required this.categoryId});
  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int currentIndex = 0;
  String searchText = "";
  int currentPage = 1;
  static const int pageSize = 8;
  List<Article> articles = [];
  bool isLoadingMore = false;
  bool hasMore = true;
  late Future<SourcesResponse> getSourcesFuture = ApiService.getSources(
    widget.categoryId,
  );
  late ScrollController _scrollController;
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    getSourcesFuture.then((sourcesResponse) {
      _sources = sourcesResponse.sources ?? [];
      if (_sources.isNotEmpty) {
        _fetchMoreNews();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100 &&
        hasMore &&
        !isLoadingMore) {
      _fetchMoreNews();
    }
  }

  List<Source> _sources = [];

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getSourcesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapshot.hasError || snapshot.data?.status != 'ok') {
          return ErrorIndicator();
        } else {
          _sources = snapshot.data?.sources ?? [];
          void onTabChanged(int index) async {
            if (currentIndex == index) return;
            setState(() {
              currentIndex = index;
              currentPage = 1;
              articles.clear();
              hasMore = true;
              isLoadingMore = false;
            });

            _fetchMoreNews();
          }

          List<Article> filtered = articles.where((article) {
            final title = article.title?.toLowerCase() ?? "";
            final desc = article.description?.toLowerCase() ?? "";
            final search = searchText.toLowerCase();
            return title.contains(search) || desc.contains(search);
          }).toList();

          return Column(
            children: [
              DefaultTabController(
                length: _sources.length,
                child: TabBar(
                  isScrollable: true,
                  dividerColor: Colors.transparent,
                  indicatorColor: AppTheme.white,
                  tabAlignment: TabAlignment.start,
                  labelPadding: EdgeInsetsDirectional.only(start: 16),
                  tabs: _sources
                      .map(
                        (source) => TabItem(
                          source: source,
                          isSelected: currentIndex == _sources.indexOf(source),
                        ),
                      )
                      .toList(),
                  onTap: onTabChanged,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  style: Theme.of(context).textTheme.bodyMedium,
                  decoration: InputDecoration(hintText: "Search"),
                  onChanged: (val) {
                    setState(() {
                      searchText = val.trim();
                      currentPage = 1;
                      articles.clear();
                      hasMore = true;
                      isLoadingMore = false;
                    });
                    _fetchMoreNews();
                  },
                ),
              ),
              Expanded(
                child: filtered.isEmpty && !isLoadingMore
                    ? Center(child: Text('no news is found'))
                    : ListView.separated(
                        controller: _scrollController,
                        padding: EdgeInsets.only(top: 16, left: 16, right: 16),
                        itemBuilder: (_, index) {
                          if (index < filtered.length) {
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => NewsDetalisScreen(
                                      article: filtered[index],
                                    ),
                                  ),
                                );
                              },
                              child: NewsItem(filtered[index]),
                            );
                          } else {
                            if (isLoadingMore) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            } else if (!hasMore) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(child: Text("the news is over")),
                              );
                            } else {
                              return SizedBox.shrink();
                            }
                          }
                        },
                        separatorBuilder: (_, index) => SizedBox(height: 16),
                        itemCount: (isLoadingMore || !hasMore)
                            ? filtered.length + 1
                            : filtered.length,
                      ),
              ),
            ],
          );
        }
      },
    );
  }

  Future<void> _fetchMoreNews() async {
    if (_sources.isEmpty) return;

    setState(() {
      isLoadingMore = true;
    });
    final sourceId = _sources[currentIndex].id!;
    final newsResponse = await ApiService.getNews(
      sourceId,
      page: currentPage,
      pageSize: pageSize,
    );
    final newArticles = newsResponse.articles ?? [];
    setState(() {
      if (newArticles.length < pageSize) hasMore = false;
      articles.addAll(newArticles);
      currentPage++;
      isLoadingMore = false;
    });
  }
}
