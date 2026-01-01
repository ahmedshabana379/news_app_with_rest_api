
import 'package:flutter/material.dart';

class New extends StatelessWidget {
  final String image;
  final String title;
  final String date;
  final String author;
  const New({super.key, required this.image, required this.title, required this.date, required this.author});

  @override
  Widget build(BuildContext context) {
    return  Row(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(image,width: 120,height:91),
        SizedBox(width: 20,),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(author,style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500),),
              SizedBox(height: 6,),
              Text(title,style: TextStyle(fontSize: 12),),
              SizedBox(height: 5,),
              SizedBox(
                  width:double.infinity ,
                  child: Text(textAlign: TextAlign.end,date,style: TextStyle(color: Color(0xffD2B0B0),fontSize: 10),)),
            ],
          ),
        )
      ],
    );
  }
}
