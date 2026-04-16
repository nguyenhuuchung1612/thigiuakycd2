import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/news_provider.dart';
import '../models/article.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {

  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final provider =
    Provider.of<NewsProvider>(context);

    return Scaffold(

      appBar: AppBar(

        title:
        const Text("Favorite News"),

        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.red,
                Colors.pink
              ],
            ),
          ),
        ),
      ),

      body: provider.favorites.isEmpty

      // EMPTY UI

          ? Center(

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: const [

            Icon(
              Icons.favorite_border,
              size: 80,
              color: Colors.grey,
            ),

            SizedBox(height: 10),

            Text(
              "No favorite news yet",

              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      )

      // LIST FAVORITE

          : ListView.builder(

        itemCount:
        provider.favorites.length,

        itemBuilder:
            (context, index) {

          final Article article =
          provider.favorites[index];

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
              const EdgeInsets
                  .symmetric(
                horizontal: 10,
                vertical: 6,
              ),

              decoration:
              BoxDecoration(

                color: Colors.white,

                borderRadius:
                BorderRadius
                    .circular(15),

                boxShadow: [

                  BoxShadow(
                    color: Colors.grey
                        .withOpacity(
                        0.2),
                    blurRadius: 6,
                  )
                ],
              ),

              child: Row(

                children: [

                  // IMAGE

                  Hero(

                    tag: article.id,

                    child: ClipRRect(

                      borderRadius:
                      const BorderRadius
                          .horizontal(
                        left: Radius
                            .circular(
                            15),
                      ),

                      child:
                      Image.network(

                        article.imageUrl,

                        width: 100,

                        height: 80,

                        fit:
                        BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(
                      width: 10),

                  // TITLE

                  Expanded(

                    child: Text(

                      article.title,

                      maxLines: 2,

                      overflow:
                      TextOverflow
                          .ellipsis,

                      style:
                      const TextStyle(
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                  ),

                  // REMOVE BUTTON

                  IconButton(

                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),

                    onPressed: () {

                      provider
                          .toggleFavorite(
                          article);

                      ScaffoldMessenger.of(
                          context)
                          .showSnackBar(

                        const SnackBar(

                          content: Text(
                            "Removed from Favorite",
                          ),

                          duration:
                          Duration(
                              seconds:
                              1),
                        ),
                      );

                    },
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}