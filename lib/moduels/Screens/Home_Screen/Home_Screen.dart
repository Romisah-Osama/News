import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/core/Extension/extension.dart';
import 'package:news/core/theme/app_colors.dart';
import 'package:news/moduels/Screens/Home_Screen/cubit/cubit.dart';
import 'package:news/moduels/Screens/Home_Screen/cubit/state.dart';
import 'News_Screen.dart';
import 'Widget/categoryCard.dart';
import 'const/CategoryData.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NewsCubit(),
      child: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          var cubit = context.watch<NewsCubit>();

          return Scaffold(
            drawer: cubit.isSearchMode
                ? null
                : Drawer(
                    backgroundColor: AppColors.black,
                    child: Column(
                      children: [
                        DrawerHeader(
                          decoration: BoxDecoration(color: AppColors.white),
                          child: Center(
                            child: Text(
                              'News App',
                              style: context.appTextTheme.titleMedium,
                            ),
                          ),
                        ),
                        ListTile(
                          onTap: () {
                            Navigator.pop(context);
                            cubit.onsetNull();
                          },
                          title: Text('Go To Home'),
                          leading: Icon(Icons.home_outlined),
                          iconColor: AppColors.white,
                          titleTextStyle: context.appTextTheme.titleSmall,
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Divider(color: Colors.white24),
                        ),
                      ],
                    ),
                  ),
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(70),
              child: SafeArea(
                bottom: false,
                child: AppBar(
                  centerTitle: true,
                  title: cubit.isSearchMode
                      ? Container(
                    margin: EdgeInsets.only(right: 8),
                    child: TextFormField(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white12,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: AppColors.white,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: AppColors.white,
                            width: 2,
                          ),
                        ),
                        hintText: 'Search',
                        hintStyle: TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                        ),
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          color: AppColors.white,
                        ),
                        suffixIcon: InkWell(
                          onTap: () {
                            cubit.changeState();
                          },
                          child: Icon(
                            Icons.close,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                      style: TextStyle(color: AppColors.white),
                    ),
                  )
                      : Center(
                    child: Text(
                      cubit.selectedCategory?.title ?? 'Home',
                      style: context.appTextTheme.titleSmall,
                    ),
                  ),
                  actions: cubit.isSearchMode
                      ? []
                      : [
                    InkWell(
                      onTap: () {
                        cubit.changeState();
                      },
                      child: Icon(
                        Icons.search_rounded,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 8),
                  ],
                ),
              ),
            ),
            body: cubit.selectedCategory == null
                ? ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: CategoryData.categories.length,
                    itemBuilder: (context, index) {
                      final category = CategoryData.categories[index];
                      return Newscard(
                        category: category,
                        isLeft: index.isEven,
                        onNavigate: cubit.onselectedCategory,
                      );
                    },
                  )
                : NewsScreen(),
          );
        },
      ),
    );
  }
}
