import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../models/home_models/doctor_name_and_age.dart';
import '../../../../../repos/home_page_repo.dart';

part 'doctor_name_andage_cubit.freezed.dart';
part 'doctor_name_andage_state.dart';

class DoctorNameAndageCubit extends Cubit<DoctorNameAndageState> {
  final HomePageRepo homePageRepo;
  DoctorNameAndageCubit(this.homePageRepo)
    : super(DoctorNameAndageState.initial());
  Future<void> fetchDoctorsNameAndAge() async {
    emit(DoctorNameAndageState.Loading());
    try {
      final doctors = await homePageRepo.getDoctorsNameAndAge();
      emit(DoctorNameAndageState.Success(doctors));
    } catch (_) {
      emit(DoctorNameAndageState.Failure('error message'));
    }
  }
}
