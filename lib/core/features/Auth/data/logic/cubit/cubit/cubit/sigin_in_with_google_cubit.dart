import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../auth_repo_with_google.dart';

part 'sigin_in_with_google_cubit.freezed.dart';
part 'sigin_in_with_google_state.dart';

class SiginInWithGoogleCubit extends Cubit<SiginInWithGoogleState> {
  final AuthRepoWithGoogle authRepoWithGoogle;
  SiginInWithGoogleCubit(this.authRepoWithGoogle)
    : super(SiginInWithGoogleState.initial());
  Future<void> signInWithGoogle() async {
    emit(SiginInWithGoogleState.loading());
   try{ final response = await authRepoWithGoogle.googleSignIn();
    emit(SiginInWithGoogleState.success(response));
    } on AuthApiException catch (e){
      emit(SiginInWithGoogleState.failure(e.message));
    }
    catch (e){
      emit(SiginInWithGoogleState.failure(e.toString()));
    }
  }
}
