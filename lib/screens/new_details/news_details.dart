import 'package:flutter/material.dart';
import 'package:news_app/artical_model.dart';

class NewDetails extends StatelessWidget {
  const NewDetails({super.key, required this.model});
  final ArticleModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffaf9f9),
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Center(child: CircleAvatar(
                    backgroundColor: Colors.white,
                child: Image.asset("assets/images/Icon (3).png", width: 12))),
              ),
            ),
          ),
        ),
        title: Text(
          "New Details",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        actions: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white,
            child: Center(
              child: IconButton(
                onPressed: () {},
                icon: Image.asset("assets/images/Vector (2).png", width: 12),
              ),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.network(model.urlToImage ??""),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        model.author??"",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Row(
                        children: [
                          Image.asset("assets/images/Icon (4).png", width: 12),
                          SizedBox(width: 5),
                          Text(
                            "257",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  textAlign: TextAlign.start,
                  model.publishAt??"",
                  style: TextStyle(fontSize: 12),
                ),
              ),
              SizedBox(height: 10),
              Text(
              model.title??""
              ,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 10),
              Text(
                model.description??"",
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 10),

              Text(
                model.description??"",
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 10),

              Text(
                model.description??"",
                style: TextStyle(fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
