import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'create_account_state.dart';

class CreateAccountCubit extends Cubit<CreateAccountState> {
  CreateAccountCubit() : super(CreateAccountInitial());

  void createAccount({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    emit(CreateAccountLoading());
    try {
      var userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
      await FirebaseFirestore.instance.collection("users").doc(userCredential.user!.uid)
        .set({
        "name": name,
        "email": email,
        "phone": phone,
        "uid": userCredential.user!.uid,
      });
      emit(CreateAccountSuccess());
    } catch (e) {
      emit(CreateAccountError(e.toString()));
    }}
}