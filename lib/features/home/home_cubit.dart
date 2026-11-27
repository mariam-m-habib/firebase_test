import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  List allProducts = [];
  List filteredProducts = [];
  void getProducts() async {
    emit(HomeLoading());
    try {
      var snapshot =await FirebaseFirestore.instance.collection("products").get();
      allProducts = snapshot.docs.map((doc) => doc.data()).toList();
      filteredProducts = allProducts;
      emit(HomeSuccess());
    } catch (e) {
      emit(HomeError(e.toString()));// e to use firebase message
    }
  }
  void searchProducts(String query) {
    if (query.isEmpty) {//no search 
      filteredProducts = allProducts;
    } else {
      filteredProducts = allProducts
          .where((item) => item["name"]
          .toString()
          .toLowerCase()
          .contains(query.toLowerCase()))
          .toList();//search with letter in any position in the product name
    }
    emit(HomeSuccess());
  }
}