import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../auth_repository_with_password.dart';

part 'sign_in_with_password_cubit.freezed.dart';
part 'sign_in_with_password_state.dart';

class SignInWithPasswordCubit extends Cubit<SignInWithPasswordState> {
  SignInWithPasswordCubit(this.authRepsitory)
    : super(SignInWithPasswordState.initial());
  final AuthRepository authRepsitory;

  Future<void> signIn({required String email, required String password}) async {
    emit(SignInWithPasswordState.loading());

    try {
      var response = await authRepsitory.signInWithEmail(
        email: email,
        password: password,
      );
      emit(SignInWithPasswordState.authenticated(response.user));
    } on Exception catch (e) {
      emit(
        SignInWithPasswordState.error(
          'The request timed out. Please try again.',
        ),
      );
    }
  }
}
