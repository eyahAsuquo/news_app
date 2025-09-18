import 'package:flutter/material.dart';
import 'package:news_app/apiService/news_api.dart';
import 'package:news_app/model/news_article_model.dart';

class NAHomePage extends StatefulWidget {
  const NAHomePage({super.key});

  @override
  State<NAHomePage> createState() => _NAHomePageState();
}

NewsApi newsArticle = NewsApi();
final List category = [
  "Business",
  "Entertainment",
  "Sports",
  "Technology",
  "Health",
  "Science",
  "General",
];

final List pageNumber = [1, 2, 3, 4, 5];

String selectedCategory = "business";
int selectedPage = 1;
final country = "us";
final searchQuery = 'top-headlines';

class _NAHomePageState extends State<NAHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(221, 238, 237, 237),
      appBar: AppBar(
        toolbarHeight: 110,
        title: Text(
          "Latest News",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            height: 50,
            padding: EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: category.length,
              itemBuilder: (context, index) {
                String cat = category[index].toString().toLowerCase();
                bool isSelected = cat == selectedCategory;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = cat;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.black : Colors.grey[300],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        category[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          //News articles displayed here
          Expanded(
            child: Stack(
              children: [
                FutureBuilder(
                  future: newsArticle.fetchNews(
                    category: selectedCategory,
                    country: country,
                    searchquery: searchQuery,
                    pageNumber: selectedPage,
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                        itemCount: snapshot.data!.length,
                        itemBuilder: (contex, index) {
                          NewsArticle article = NewsArticle.fromJson(
                            snapshot.data![index],
                          );
                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.3,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      topRight: Radius.circular(20),
                                    ),
                                    image: article.imgUrl == "Unknown"
                                        ? DecorationImage(
                                            fit: BoxFit.cover,
                                            image: NetworkImage(
                                              "https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png",
                                            ),
                                          )
                                        : DecorationImage(
                                            fit: BoxFit.cover,
                                            image: NetworkImage(article.imgUrl),
                                          ),
                                  ),
                                ),
                                SizedBox(height: 0.5),
                                ListTile(
                                  title: Text(
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    article.title,
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(article.description),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text("Error: Unable to gather News!\nTry Again"),
                      );
                    } else {
                      return Center(
                        child: CircularProgressIndicator.adaptive(),
                      );
                    }
                  },
                ),
                Positioned(
                  bottom: 35,
                  child: SizedBox(
                    width: 150,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: pageNumber.length,
                      itemBuilder: (context, index) {
                        int page = pageNumber[index];
                        int pageselected = page;

                        if (pageselected <= 4) {
                          return TextButton(
                            onPressed: () {
                              setState(() {
                                pageselected == selectedPage;
                              });
                            },
                            child: Text("Next"),
                          );
                        } else {
                          return TextButton(
                            onPressed: () {
                              setState(() {
                                pageselected -= selectedPage;
                              });
                            },
                            child: Text("Previous"),
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
