import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/widgets/news_categories.dart';
import '../../home_cubit.dart';
import '../new_details/news_details.dart';
import '../search_page/search_screen.dart';

class MainPage extends StatelessWidget {
  final List<String> titles = ["All","Travel", "Technology", "Business", "Entertainment", "Sport"];

  MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => HomeCubit()..getNews(),
      child: Scaffold(
        backgroundColor: const Color(0xfffaf9f9),
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: const Color(0xfffaf9f9),
          leading: Center(
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: IconButton(
                onPressed: () {},
                icon: Image.asset("assets/images/menu.png", width: 15),
              ),
            ),
          ),
          actions: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) =>  SearchScreen()),
                  );
                },
                icon: Image.asset("assets/images/search.png", width: 15),
              ),
            ),
            const SizedBox(width: 10),
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: IconButton(
                onPressed: () {},
                icon: Image.asset("assets/images/bill.png", width: 15),
              ),
            ),
            const SizedBox(width: 10),
          ],
        ),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HomeError) {
              return Center(child: Text(state.message));
            }
            if (state is HomeSuccess) {
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Breaking News", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
                          TextButton(onPressed: () {}, child: const Text("Show More", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: Color(0xff2C57F0)))),
                        ],
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => NewDetails(model: state.news[0])));
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            state.news[0].urlToImage ?? 'https://via.placeholder.com/400',
                            fit: BoxFit.cover,
                            height: 200,
                            width: double.infinity,
                          ),
                        ),
                      ),
                       SizedBox(height: 15,),
                       SizedBox(
                        height: 50,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: titles.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                HomeCubit.get(context).getNews(category: titles[index]);
                              },
                              child: NewsCategories(
                                news: titles[index],
                                isSelected: HomeCubit.get(context).activeCategory == titles[index],
                              ),
                            );
                          },
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("News For You", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
                            Text("Show More", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: Color(0xff2C57F0))),
                          ],
                        ),
                      ),
                      ListView.separated(
                        itemCount: state.news.length - 1,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        separatorBuilder: (context, index) => const Divider(),
                        itemBuilder: (context, index) {
                          final article = state.news[index + 1];
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(builder: (context) => NewDetails(model: article)));
                            },
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    article.urlToImage ?? 'https://via.placeholder.com/150',
                                    width: 120,
                                    height: 90,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(article.author ?? "Unknown Source", style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 5),
                                      Text(
                                        article.title ?? "",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 10),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Text(article.publishAt?.substring(0, 10) ?? "", style: const TextStyle(color: Color(0xffD2B0B0), fontSize: 10)),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}