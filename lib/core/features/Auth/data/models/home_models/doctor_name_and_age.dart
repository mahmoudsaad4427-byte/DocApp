import 'package:json_annotation/json_annotation.dart';

part 'doctor_name_and_age.g.dart';

@JsonSerializable()
class DoctorNameAndAge {
  @JsonKey(name: 'doctor_name')
  final String? doctorName;

  @JsonKey(name: 'doctor_salary')
  final int? doctorsalary;
  @JsonKey(name: 'doctor_image')
  final String? doctorImage;
  @JsonKey(name: 'days_work_in_the_week')
  final String? daysWorkInTheWeek;
  @JsonKey(name: 'start_work')
  final String? startWork;
  @JsonKey(name: 'end_work')
  final String? endWork;

  const DoctorNameAndAge({
    this.doctorName,
    this.doctorsalary,
    this.doctorImage,
    this.daysWorkInTheWeek,
    this.endWork,
    this.startWork,
  });

  factory DoctorNameAndAge.fromJson(Map<String, dynamic> json) =>
      _$DoctorNameAndAgeFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorNameAndAgeToJson(this);
}
