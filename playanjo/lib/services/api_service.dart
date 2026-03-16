import 'package:dio/dio.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiService {

  static final Dio dio = Dio();

  static late PersistCookieJar cookieJar;

  static Future<void> init() async {

    final dir = await getApplicationDocumentsDirectory();

    cookieJar = PersistCookieJar(
      storage: FileStorage("${dir.path}/cookies"),
    );

    dio.options.baseUrl = dotenv.env['API_URL']!;

    dio.options.headers = {
      "Content-Type": "application/json"
    };

    dio.interceptors.add(
      CookieManager(cookieJar),
    );
  }
}