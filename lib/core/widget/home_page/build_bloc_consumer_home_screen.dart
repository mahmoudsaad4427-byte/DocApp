import 'package:docaap/core/features/Auth/data/logic/cubit/cubit/cubit/cubit/doctor_name_andage_cubit.dart';
import 'package:docaap/core/features/Auth/data/models/home_models/doctor_name_and_age.dart';
import 'package:docaap/core/helpers/spacing.dart';
import 'package:docaap/core/theming/colors.dart';
import 'package:docaap/core/theming/textstyle.dart';
import 'package:docaap/core/widget/login_screen_doc_app/login_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

Widget buildBlocBuilderHomeScreen() {
  return BlocBuilder<DoctorNameAndageCubit, DoctorNameAndageState>(
    builder: (context, state) {
      return state.when(
        initial: () => SizedBox.shrink(),
        Loading: () => loadingPrograss(),
        Success: doctorNameAndAgeLoaded,
        Failure: (errorMessage) => failureWidget(errorMessage),
      );
    },
  );
}

Widget loadingPrograss() {
  return Center(child: CircularProgressIndicator(color: ColorsManager.myWhite));
}

Widget failureWidget(String errorMessage) {
  return Center(child: Text(errorMessage, style: AppTextStyle.graywithw500));
}

Widget doctorNameAndAgeLoaded(List<DoctorNameAndAge> doctors) {
  if (doctors.isEmpty) {
    return Center(child: Text('NO Doctors'));
  }
  return ListView.builder(
    itemCount: doctors.length,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    scrollDirection: Axis.vertical,
    itemBuilder: (context, index) {
      final doctor = doctors[index];

      return Container(
        margin: EdgeInsets.only(bottom: 12),

        child: Row(
          children: [
            Container(
              width: 130.w,
              height: 110.h,
              decoration: BoxDecoration(
                color: ColorsManager.lightgray,
                borderRadius: BorderRadius.circular(16),
              ),
              child: doctor.doctorImage != null
                  ? GestureDetector(
                      onTap: () {
                        showModalBottomSheet(backgroundColor: ColorsManager.lightgray,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.vertical(
                              top: Radius.circular(16.r),
                            ),
                          ),
                          context: context,
                          builder: (context) => Padding(
                            padding: EdgeInsetsDirectional.symmetric(
                              horizontal: 24.w,
                              vertical: 16.h,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text.rich(
                                      TextSpan(
                                        text: 'Doctor Name: ',
                                        style: AppTextStyle.blackWithW700,
                                        children: [
                                          TextSpan(
                                            text:
                                                doctor.doctorName ??
                                                'No Doctor Name Displayed',
                                            style: AppTextStyle.graywithw500,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Text.rich(
                                  TextSpan(
                                    text:doctor.doctorsalary !=null?
                                        'Doctor Salary:${doctor.doctorsalary}':'NO Salary Displayed',
                                    style: AppTextStyle.blackWithW700,
                                  ),
                                ),
                                 Text.rich(
                                  TextSpan(
                                    text:doctor.startWork??'NO Data',
                                       
                                    style: AppTextStyle.blackWithW700,
                                  ),
                                ),
                                LoginButton(text: 'Appintment')
                              ],
                            ),
                          ),
                        );
                      },
                      child: ClipRRect(borderRadius: BorderRadiusGeometry.circular(8),
                        child: Image.network(
                          doctor.doctorImage!,
                          width: 50.w,
                          height: 60.h,
                          fit: BoxFit.cover,
                          
                        ),
                      ),
                    )
                  : Icon(Icons.person, color: ColorsManager.lightergray),
            ),
            Spacing.width(16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.doctorName ?? 'no doctors',
                    style: AppTextStyle.graywithw500,
                  ),
                  Spacing.Height(12.h),
                  Text(
                    doctor.doctorsalary != null
                        ? 'Consultation fee:${doctor.doctorsalary}'
                        : 'no',
                    style: AppTextStyle.graywithw500,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

class BuildBlocConsumerHomeScreen extends StatefulWidget {
  const BuildBlocConsumerHomeScreen({super.key});

  @override
  State<BuildBlocConsumerHomeScreen> createState() =>
      _BuildBlocConsumerHomeScreenState();
}

class _BuildBlocConsumerHomeScreenState
    extends State<BuildBlocConsumerHomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DoctorNameAndageCubit>().fetchDoctorsNameAndAge();
  }

  @override
  Widget build(BuildContext context) {
    return buildBlocBuilderHomeScreen();
  }
}
