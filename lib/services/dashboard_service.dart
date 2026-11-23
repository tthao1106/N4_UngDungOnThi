import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/dashboard_summary.dart';

class DashboardService {
  static const String baseUrl = 'https://bjn18zg9-5270.asse.devtunnels.ms';
  static Future<DashboardSummary> getDashboardSummary() async 
  {
    final url = Uri.parse('$baseUrl/api/admin/Dashboard/summary'); //Uri.parse() chuyển chuỗi URL thành đối tượng Uri để thư viện HTTP sử dụng.
    print('URL: $url');
    final response = await http.get(url);
    if(response.statusCode == 200)
    {
      final data = jsonDecode(response.body);
      return DashboardSummary.fromJson(data);
    }
    else 
    {
      throw Exception("Không thể tải dữ liệu dashboard: ${response.statusCode}");
    }
  }
}