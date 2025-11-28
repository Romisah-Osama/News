import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/core/Extension/extension.dart';
import 'package:news/moduels/Screens/Home_Screen/Widget/NewsWidget.dart';
import 'package:news/moduels/Screens/Home_Screen/cubit/cubit.dart';
import 'package:news/moduels/Screens/Home_Screen/cubit/state.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import 'NewsDetails_Screen.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key,});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
late NewsCubit cubit;
@override
  void initState() {
    // Future.delayed(Duration.zero,() {
    //   cubit.init();
    // },);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    cubit = context.read<NewsCubit>();
    return Column(
      children: [
        BlocBuilder<NewsCubit,NewsState>(
          builder: (context, state) {
            if(state is GetSourcesLoadingState)
              return Center(child: CircularProgressIndicator(),);
            else if(state is GetSourcesSuccessState)
              return DefaultTabController(
                length: cubit.sources.length,
                child: TabBar(
                  onTap:(index){
                    cubit.onselectedSource(index);
                  } ,
                  isScrollable: true,
                  unselectedLabelStyle: context.appTextTheme.headlineMedium,
                  labelStyle: context.appTextTheme.bodyMedium,
                  indicatorColor: AppColors.white,
                  dividerColor: Colors.transparent,
                  tabAlignment: TabAlignment.start,
                  tabs: cubit.sources.map((e) {
                    return Tab(child: Text(e.name ?? ""));
                  }).toList(),
                ),
              );
            else
              return Text('error');
          },
          buildWhen: (previous, current) {
            return current is GetSourcesSuccessState || current is GetSourcesLoadingState || current is GetSourcesErrorState;
          },
        ),
        BlocBuilder<NewsCubit,NewsState>(builder: (context, state) {
          if(state is GetNewsLoadingState)
            return Center(child: CircularProgressIndicator(),);
          else if(state is GetNewsSuccessState)
            return Expanded(
                child: ListView.builder(
                  itemCount: cubit.articals.length,
                  itemBuilder: (context, index) {
                    return NewsWidget(articles: cubit.articals[index], onTap: () {
                       showModalBottomSheet(
                         context: context, builder: (context) {
                         return Padding(
                           padding: const EdgeInsets.all(10.0),
                           child: Column(
                             mainAxisSize: MainAxisSize.min,
                             children: [
                               ClipRRect(
                                 child: CachedNetworkImage( imageUrl: cubit.articals[index].urlToImage ?? '',fit: BoxFit.fill,height: 220,width: double.infinity,),
                                 borderRadius: BorderRadius.circular(8),
                               ),
                               SizedBox(height: 8,),
                               Text(cubit.articals[index].description ?? '',style: context.appTextTheme.bodySmall,),
                               SizedBox(height: 8,),
                               MaterialButton(
                                  color: AppColors.black,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                 height: 55
                                 ,onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => NewsDetailsScreen(articles:  cubit.articals[index],)));
                               },child: Center(child: Text('View Full Articel',style: context.appTextTheme.bodyMedium,)))
                             ],
                           ),
                         );
                       },);
                    },);
                  },
                )
            );
          else
            return Text('error');
        }, buildWhen: (previous, current) {
          return current is GetNewsSuccessState || current is GetNewsLoadingState || current is GetNewsErrorState;
        },)


      ],
    );
  }
}

