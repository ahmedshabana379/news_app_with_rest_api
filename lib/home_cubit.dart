import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'artical_model.dart';

part 'models/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  final dio = Dio();
  String activeCategory = "Travel";

  static HomeCubit get(context) => BlocProvider.of(context);

  Future<void> getNews({String category = "Travel"}) async {
    activeCategory = category;
    try {
      emit(HomeLoading());
      final Response response = await dio.get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          "q": category,
          "apiKey": "f1afd8bafff341abbd05c11c7178c090"
        },
      );
      final articles = response.data["articles"] as List;
      final data = articles.map((article) => ArticleModel.fromJson(article)).toList();
      emit(HomeSuccess(data));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> searchNews({required String query}) async {
    try {
      emit(HomeLoading());
      final Response response = await dio.get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          "q": query.isEmpty ? "everything" : query,
          "apiKey": "f1afd8bafff341abbd05c11c7178c090"
        },
      );
      final articles = response.data["articles"] as List;
      final data = articles.map((article) => ArticleModel.fromJson(article)).toList();
      emit(HomeSuccess(data));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}