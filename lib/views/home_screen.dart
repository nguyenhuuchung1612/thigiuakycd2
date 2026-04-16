import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/news_provider.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  @override
  void initState() {

    super.initState();

    Future.microtask(() =>
        Provider.of<NewsProvider>(
          context,
          listen: false,
        ).fetchNews());
  }

  @override
  Widget build(BuildContext context) {

    final provider =
    Provider.of<NewsProvider>(context);

    return Scaffold(

      appBar: AppBar(

        title: const Text("News App"),

        flexibleSpace: Container(

          decoration:
          const BoxDecoration(

            gradient: LinearGradient(
              colors: [
                Colors.blue,
                Colors.indigo
              ],
            ),
          ),
        ),
      ),

      body: Column(
        children: [

          // SEARCH BOX

          Padding(
            padding: const EdgeInsets.all(10),

            child: TextField(

              decoration: InputDecoration(

                hintText: "Search news...",

                prefixIcon:
                const Icon(Icons.search),

                filled: true,

                fillColor: Colors.white,

                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),

              onChanged: (value) {
                provider.search(value);
              },
            ),
          ),

          Expanded(

            child: provider.isLoading

                ? const Center(
              child:
              CircularProgressIndicator(),
            )

                : RefreshIndicator(

              onRefresh: () =>
                  provider.fetchNews(),

              child: ListView.builder(

                itemCount:
                provider.articles.length,

                itemBuilder:
                    (context, index) {

                  final article =
                  provider.articles[index];

                  final isFav =
                  provider.isFavorite(
                      article);

                  return GestureDetector(

                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailScreen(
                                  article:
                                  article),
                        ),
                      );

                    },

                    child: Container(

                      margin:
                      const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6),

                      decoration:
                      BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(
                            15),

                        boxShadow: [

                          BoxShadow(
                            color: Colors.grey
                                .withOpacity(
                                0.2),
                            blurRadius: 6,
                          )
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [

                          // IMAGE

                          Stack(

                            children: [

                              Hero(

                                tag:
                                article.id,

                                child: ClipRRect(

                                  borderRadius:
                                  const BorderRadius
                                      .vertical(
                                    top: Radius
                                        .circular(
                                        15),
                                  ),

                                  child:
                                  Image.network(
                                    article
                                        .imageUrl,

                                    height: 180,

                                    width: double
                                        .infinity,

                                    fit: BoxFit
                                        .cover,
                                  ),
                                ),
                              ),

                              Positioned(

                                right: 10,
                                top: 10,

                                child:
                                CircleAvatar(

                                  backgroundColor:
                                  Colors.white,

                                  child:
                                  IconButton(

                                    icon: Icon(

                                      isFav
                                          ? Icons
                                          .favorite
                                          : Icons
                                          .favorite_border,

                                      color: Colors
                                          .red,
                                    ),

                                    onPressed: () {

                                      provider
                                          .toggleFavorite(
                                          article);
                                    },
                                  ),
                                ),
                              )
                            ],
                          ),

                          Padding(
                            padding:
                            const EdgeInsets
                                .all(10),

                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                              children: [

                                Text(
                                  article.title,

                                  style:
                                  const TextStyle(
                                    fontSize: 16,
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                  ),
                                ),

                                const SizedBox(
                                    height: 5),

                                Text(
                                  article.body,

                                  maxLines: 2,

                                  overflow:
                                  TextOverflow
                                      .ellipsis,
                                ),

                                const SizedBox(
                                    height: 5),

                                Text(
                                  article.date,

                                  style:
                                  const TextStyle(
                                    fontSize: 12,
                                    color:
                                    Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}