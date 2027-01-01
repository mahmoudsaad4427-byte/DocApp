// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_name_and_age.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoctorNameAndAge _$DoctorNameAndAgeFromJson(Map<String, dynamic> json) =>
    DoctorNameAndAge(
      doctorName: json['doctor_name'] as String?,
      doctorsalary: (json['doctor_salary'] as num?)?.toInt(),
      doctorImage: json['doctor_image'] as String?,
      daysWorkInTheWeek: json['days_work_in_the_week'] as String?,
      endWork: json['end_work'] as String?,
      startWork: json['start_work'] as String?,
    );

Map<String, dynamic> _$DoctorNameAndAgeToJson(DoctorNameAndAge instance) =>
    <String, dynamic>{
      'doctor_name': instance.doctorName,
      'doctor_salary': instance.doctorsalary,
      'doctor_image': instance.doctorImage,
      'days_work_in_the_week': instance.daysWorkInTheWeek,
      'start_work': instance.startWork,
      'end_work': instance.endWork,
    };
