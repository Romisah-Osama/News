import 'package:flutter/material.dart';
import 'package:news/core/Extension/extension.dart';
import 'package:news/moduels/Screens/Home_Screen/const/CategoryData.dart';

import '../../../../core/theme/app_colors.dart';

class Newscard extends StatefulWidget {
  final CategoryData category;
  final bool isLeft;
  final Function(CategoryData value) onNavigate;
  const Newscard({super.key, required this.category, required this.isLeft, required this.onNavigate});

  @override
  State<Newscard> createState() => _NewscardState();
}

class _NewscardState extends State<Newscard> {
  Offset offset = Offset(0, 0);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 16,right: 16,top: 16),
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
      ),child: Row(
      textDirection: widget.isLeft? TextDirection.ltr : TextDirection.rtl,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.asset(widget.category.image),),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(widget.category.title,style: context.appTextTheme.titleLarge,),
              GestureDetector(
                onHorizontalDragUpdate: (details) {
                  if(widget.isLeft){
                    if(offset.dx > 0){
                      offset = Offset(0, 0);
                    }
                    else if(offset.dx >= -120 ){
                      offset += details.delta;
                    } else{
                      offset = Offset(0, 0);
                    }
                  } else{
                    if(offset.dx < 0){
                      offset = Offset(-120, 0);
                    }
                    else if(offset.dx <= 120 ){
                      offset += details.delta;
                    } else{
                      offset = Offset(120, 0);
                    }
                  }
                  setState(() {
                  });
                  print(offset);
                  print('Offset of dx ${offset.dx}');
                },
                onHorizontalDragEnd: (details) {
                    offset = Offset(0, 0);
                    widget.onNavigate(widget.category);
                },

                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.black.withAlpha(100),
                    borderRadius: BorderRadius.circular(84),
                  ),child: Row(
                  textDirection: widget.isLeft? TextDirection.ltr:  TextDirection.rtl,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10,bottom: 10,left: 16,right: 13),
                      child: Text('View All',style: context.appTextTheme.bodyLarge,),
                    ),
                    Transform.translate(
                      offset: offset,
                      child: CircleAvatar(
                        backgroundColor: AppColors.black,
                        foregroundColor: AppColors.white,
                        child: Directionality(
                            textDirection: widget.isLeft? TextDirection.ltr:  TextDirection.rtl,
                            child: Icon(Icons.arrow_back_ios)),
                      ),
                    ),
                  ],
                                ),
                ),
              )
            ],
          ),
        )
      ],
    ),
    );
  }
}
