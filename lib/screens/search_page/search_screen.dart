import 'package:flutter/material.dart';

import '../search_result/search_result.dart';

class SearchScreen extends StatelessWidget {
  List<String> titles = ["travel", "Technology", "Business", "Entertainment"];
   SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffaf9f9),

      
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                 children: [
                   Expanded(flex: 4,
                     child: TextField(
                       onSubmitted: (value) {
                         Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SearchResultScreen(query: value,)));
                       },
                       decoration: InputDecoration(
                         suffixIcon: Icon(Icons.highlight_remove),
                         prefixIcon: Icon(Icons.search),
                         filled: true,
                         fillColor: Colors.grey.shade300,
                         border: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(10),
                           borderSide: BorderSide.none
                         ),
        
                         hint: Text("Search")
        
                       ),
                     ),
                   ),
                   SizedBox(width: 10,),
                   Text("Cancel")
                 ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
