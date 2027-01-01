part of 'doctor_name_andage_cubit.dart';

@freezed
class DoctorNameAndageState with _$DoctorNameAndageState {
  const factory DoctorNameAndageState.initial() = _Initial;
  const factory DoctorNameAndageState.Loading() = _Loading;
  const factory DoctorNameAndageState.Success(List<DoctorNameAndAge> doctor) = _Success;
  const factory DoctorNameAndageState.Failure(String errormessage) = _Failure;
}
