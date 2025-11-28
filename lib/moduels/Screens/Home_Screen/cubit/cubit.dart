import 'package:bloc/bloc.dart';
import 'package:news/moduels/Screens/Home_Screen/cubit/state.dart';

import '../../../../core/Api/Api_Manager.dart';
import '../../../../core/Api/model/news_response.dart';
import '../const/CategoryData.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(InitState());

  ApiManager _apiManager = ApiManager();
  Source? selectedSources;
  CategoryData? selectedCategory;
  List<Articles> articals = [];
  List<Source> sources = [];
  bool isSearchMode = false;

  Future<void> init() async {
    articals.clear();
    sources.clear();
    await getSources();
    await getNews(null);
  }

  Future<void> getNews(String? sourceId) async {
    articals.clear();
    emit(GetNewsLoadingState());
    try {
      articals = await _apiManager.getNews(sourceId ?? selectedSources!.id!);
      emit(GetNewsSuccessState());
    } catch (e) {
      emit(GetNewsErrorState());
      print(e);
    }
  }

  Future<void> getSources() async {
    emit(GetSourcesLoadingState());
    try {
      sources = await _apiManager.getSources(selectedCategory!.id);
      selectedSources = sources.first;
      emit(GetSourcesSuccessState());
    } catch (e) {
      emit(GetSourcesErrorState());
      print(e);
    }
  }

  void onselectedCategory(CategoryData category) async {
    selectedCategory = category;
    emit(onSelectedCategory());
    await getSources();
    await getNews(null);
  }

  void onsetNull() {
    selectedCategory = null;
    emit(onSelectedCategory());
  }

  void onselectedSource(int index) async{
    selectedSources = sources[index];
    emit(onSelectedSource());
    await getNews(null);
  }
  void changeState(){
    isSearchMode = !isSearchMode;
    emit(ChangeState());
  }
}