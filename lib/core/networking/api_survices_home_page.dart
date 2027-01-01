import 'package:supabase_flutter/supabase_flutter.dart';

class ApiSurvicesHomePage {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getDoctorsNameAndAge() async {
    return await _client
        .from('doctor')
        .select(
          'doctor_name, doctor_salary, doctor_image, )',
        );
        
  }
}
