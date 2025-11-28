// import 'package:flutter/cupertino.dart';
// import 'package:news/core/Api/Api_Manager.dart';
// import 'package:news/core/Api/model/news_response.dart';
//
// import '../const/CategoryData.dart';
//
// class HomeViewModel extends ChangeNotifier {
//   ApiManager _apiManager = ApiManager();
//   Source? selectedSources;
//   CategoryData? selectedCategory;
//   List<Articles> articals = [];
//   List<Source> sources = [];
//
//   Future<void> init() async {
//     articals.clear();
//     sources.clear();
//     await getSources();
//     await getNews(null);
//   }
//   NewsViewState getNewsState = NewsViewState.loading;
//   NewsViewState getSourcesState = NewsViewState.loading;
//   Future<void> getNews(String? sourceId) async {
//     articals.clear();
//     getNewsState = NewsViewState.loading;
//     notifyListeners();
//     try {
//       articals = await _apiManager.getNews(sourceId??selectedSources!.id!);
//       getNewsState = NewsViewState.success;
//       notifyListeners();
//     } catch (e) {
//       getNewsState = NewsViewState.error;
//       notifyListeners();
//       print(e);
//     }
//   }
//
//   Future<void> getSources() async {
//     getSourcesState = NewsViewState.loading;
//     notifyListeners();
//     try {
//       sources = await _apiManager.getSources(selectedCategory!.id);
//       selectedSources = sources.first;
//       getSourcesState = NewsViewState.success;
//       notifyListeners();
//     } catch (e) {
//       getSourcesState = NewsViewState.error;
//       notifyListeners();
//       print(e);
//     }
//   }
//   void onselectedCategory(CategoryData category){
//     selectedCategory = category;
//     notifyListeners();
//   }
//   void onsetNull(){
//     selectedCategory = null;
//     notifyListeners();
//   }
//   void onselectedSource(int index){
//     selectedSources = sources[index];
//     notifyListeners();
//   }
// }
//
// enum NewsViewState{
//   loading,
//   success,
//   error,
// }