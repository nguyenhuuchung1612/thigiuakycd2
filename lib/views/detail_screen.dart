import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/article.dart';
import '../providers/news_provider.dart';

class DetailScreen extends StatelessWidget {

  final Article article;

  const DetailScreen({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {

    final provider =
    Provider.of<NewsProvider>(context);

    final isFav =
    provider.isFavorite(article);

    return Scaffold(

      appBar: AppBar(

        title: const Text("News Detail"),

        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue,
                Colors.indigo
              ],
            ),
          ),
        ),

        actions: [

          IconButton(

            icon: Icon(
              isFav
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.red,
            ),

            onPressed: () {

              provider.toggleFavorite(
                  article);

              ScaffoldMessenger.of(context)
                  .showSnackBar(

                SnackBar(

                  content: Text(

                    provider.isFavorite(article)

                        ? "Added to Favorite"
                        : "Removed from Favorite",

                  ),

                  duration:
                  const Duration(seconds: 1),
                ),
              );

            },
          )
        ],
      ),

      body: SingleChildScrollView(

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            // HERO IMAGE

            Hero(
              tag: article.id,

              child: ClipRRect(

                borderRadius:
                const BorderRadius.only(
                  bottomLeft:
                  Radius.circular(20),
                  bottomRight:
                  Radius.circular(20),
                ),

                child: Image.network(
                  article.imageUrl,

                  width: double.infinity,

                  height: 250,

                  fit: BoxFit.cover,
                ),
              ),
            ),

            Padding(

              padding:
              const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  // TITLE

                  Text(
                    article.title,

                    style:
                    const TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // DATE

                  Row(

                    children: [

                      const Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        article.date,

                        style:
                        const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // CONTENT

                  Text(
                    article.body,

                    style:
                    const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // FAVORITE BUTTON

                  Center(

                    child:
                    ElevatedButton.icon(

                      onPressed: () {

                        provider
                            .toggleFavorite(
                            article);

                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(

                          SnackBar(

                            content: Text(

                              provider
                                  .isFavorite(
                                  article)

                                  ? "Added to Favorite"
                                  : "Removed from Favorite",

                            ),

                            duration:
                            const Duration(
                                seconds: 1),
                          ),
                        );

                      },

                      icon: Icon(
                        provider.isFavorite(
                            article)
                            ? Icons.favorite
                            : Icons
                            .favorite_border,
                      ),

                      label: Text(
                        provider.isFavorite(
                            article)
                            ? "Remove Favorite"
                            : "Add to Favorite",
                      ),

                      style:
                      ElevatedButton
                          .styleFrom(

                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 25,
                          vertical: 12,
                        ),

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius
                              .circular(12),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}