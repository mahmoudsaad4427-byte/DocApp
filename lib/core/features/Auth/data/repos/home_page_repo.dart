import '../../../../networking/api_survices_home_page.dart';
import '../models/home_models/doctor_name_and_age.dart';

class HomePageRepo {
  final ApiSurvicesHomePage apiSurvicesHomePage;
  HomePageRepo(this.apiSurvicesHomePage);
  Future<List<DoctorNameAndAge>> getDoctorsNameAndAge() async {
    final rowlist = await apiSurvicesHomePage.getDoctorsNameAndAge();
    final doctorList = rowlist.map((item){return DoctorNameAndAge.fromJson(Map <String ,dynamic>.from(item as Map),);}).toList();
    return doctorList;
  }
}
