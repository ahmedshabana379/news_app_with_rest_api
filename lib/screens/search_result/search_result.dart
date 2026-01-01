import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/home_cubit.dart';

import '../new_details/news_details.dart';

class SearchResultScreen extends StatelessWidget {
  final String query;
  const SearchResultScreen({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) =>HomeCubit()..searchNews(query: query),
      child: Scaffold(
        backgroundColor: Color(0xfffaf9f9),
        appBar: AppBar(
          backgroundColor: Color(0xfffaf9f9),
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: BackButton(),
          title: Text("Search Result",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
          centerTitle: true,
        ),
        body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
        return Center(child: CircularProgressIndicator());
        }
          if (state is HomeError) {
        return Center(child: Text(state.message));
        }
          if (state is HomeSuccess) {
      return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: state.news.length,
              separatorBuilder: (context, index) => Divider(),
              itemBuilder: (context, index) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>NewDetails(model: state.news[index],)));
                  },
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            Text(state.news[index].title??" ",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                            Align(
                                alignment: AlignmentGeometry.centerLeft,
                                child: Text(state.news[index].author ??"",style: TextStyle(fontSize: 12,color: Color(0xff6D6265)),)),
                          ],
                        ),
                      ),
                      Expanded(child: Image.network(state.news[index].urlToImage??""))
                    ],
                  ),
                ),
                SizedBox(height: 30,),
                // Row(
                //   children: [
                //     Expanded(
                //       flex: 2,
                //       child: Column(
                //         children: [
                //           Text("Chhattisgarh Polls: Ex Cong MLA Blames TS De",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                //           Align(
                //               alignment: AlignmentGeometry.centerLeft,
                //               child: Text("Ahmed Shabana - June 13,2024",style: TextStyle(fontSize: 12,color: Color(0xff6D6265)),)),
                //         ],
                //       ),
                //     ),
                //     Expanded(child: Image.asset("assets/images/Rectangle 3 (3).png"))
                //   ],
                // ),
                // SizedBox(height: 30,),
                // Row(
                //   children: [
                //     Expanded(
                //       flex: 2,
                //       child: Column(
                //         children: [
                //           Text("Chhattisgarh Polls: Ex Cong MLA Blames TS De",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                //           Align(
                //               alignment: AlignmentGeometry.centerLeft,
                //               child: Text("Ahmed Shabana - June 13,2024",style: TextStyle(fontSize: 12,color: Color(0xff6D6265)),)),
                //         ],
                //       ),
                //     ),
                //     Expanded(child: Image.asset("assets/images/Rectangle 3 (3).png"))
                //   ],
                // ),
                // SizedBox(height: 30,),
                // Row(
                //   children: [
                //     Expanded(
                //       flex: 2,
                //       child: Column(
                //         children: [
                //           Text("Chhattisgarh Polls: Ex Cong MLA Blames TS De",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                //           Align(
                //               alignment: AlignmentGeometry.centerLeft,
                //               child: Text("Ahmed Shabana - June 13,2024",style: TextStyle(fontSize: 12,color: Color(0xff6D6265)),)),
                //         ],
                //       ),
                //     ),
                //     Expanded(child: Image.asset("assets/images/Rectangle 3 (3).png"))
                //   ],
                // ),

              ],
            ),
          ),
        )
          );
        }
          return SizedBox();
        }
      ),
      ),
    );
  }
}
