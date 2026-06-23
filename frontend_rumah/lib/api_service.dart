import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {

  static const String baseUrl =
      "http://192.168.18.10:3000";

  Future<bool> login({
    required String email,
    required String password,
  }) async {

    try {

      final response =
          await http.post(

        Uri.parse(
          "$baseUrl/login",
        ),

        headers: {
          "Content-Type":
          "application/json",
        },

        body: jsonEncode({

          "email":
          email,

          "password":
          password,

        }),

      );

      if (
      response.statusCode == 200
      ) {

        final data =
        jsonDecode(
            response.body);

        SharedPreferences prefs =
        await SharedPreferences
            .getInstance();

        await prefs.setString(
          "token",
          data["token"],
        );

        return true;

      }

      return false;

    } catch (e) {

      return false;

    }

  }

  Future<String?> getToken()
  async {

    SharedPreferences prefs =
    await SharedPreferences
        .getInstance();

    return prefs.getString(
      "token",
    );

  }

  Future<void> logout()
  async {

    SharedPreferences prefs =
    await SharedPreferences
        .getInstance();

    await prefs.clear();

  }

  Future<Map<String,dynamic>?>
  getProfile()
  async {

    try {

      final token =
      await getToken();

      final response =
      await http.get(

        Uri.parse(
          "$baseUrl/me",
        ),

        headers: {

          "Authorization":
          "Bearer $token"

        },

      );

      if (
      response.statusCode == 200
      ) {

        return jsonDecode(
            response.body);

      }

      return null;

    } catch (e) {

      return null;

    }

  }

  Future<Map<String,dynamic>?>
  getDashboard()
  async {

    try {

      final token =
      await getToken();

      final response =
      await http.get(

        Uri.parse(
          "$baseUrl/dashboard",
        ),

        headers: {

          "Authorization":
          "Bearer $token"

        },

      );

      if (
      response.statusCode == 200
      ) {

        return jsonDecode(
            response.body);

      }

      return null;

    } catch (e) {

      return null;

    }

  }

  Future<List<dynamic>>
  getRumah()
  async {

    try {

      final token =
      await getToken();

      final response =
      await http.get(

        Uri.parse(
          "$baseUrl/rumah",
        ),

        headers: {

          "Authorization":
          "Bearer $token"

        },

      );

      if (
      response.statusCode == 200
      ) {

        return jsonDecode(
            response.body);

      }

      return [];

    } catch (e) {

      return [];

    }

  }

  Future<Map<String,dynamic>?>
  getRumahDetail(
      int id
      )
  async {

    try {

      final token =
      await getToken();

      final response =
      await http.get(

        Uri.parse(
          "$baseUrl/rumah/$id",
        ),

        headers: {

          "Authorization":
          "Bearer $token"

        },

      );

      if (
      response.statusCode == 200
      ) {

        return jsonDecode(
            response.body);

      }

      return null;

    } catch (e) {

      return null;

    }

  }

  Future<bool> saveRumah({

    required String namaRumah,

    required String lokasi,

    required String harga,

    required String deskripsi,

    File? foto,

  }) async {

    try {

      final token =
      await getToken();

      var request =
      http.MultipartRequest(

        "POST",

        Uri.parse(
          "$baseUrl/rumah",
        ),

      );

      request.headers[
      "Authorization"
      ] =
      "Bearer $token";

      request.fields[
      "nama_rumah"
      ] =
          namaRumah;

      request.fields[
      "lokasi"
      ] =
          lokasi;

      request.fields[
      "harga"
      ] =
          harga;

      request.fields[
      "deskripsi"
      ] =
          deskripsi;

      if (
      foto != null
      ) {

        request.files.add(

          await http.MultipartFile
              .fromPath(
            "pic",
            foto.path,
          ),

        );

      }

      final response =
      await request.send();

      return
          response.statusCode
              == 201;

    } catch (e) {

      return false;

    }

  }

  Future<bool> updateRumah({

    required int id,

    required String namaRumah,

    required String lokasi,

    required String harga,

    required String deskripsi,

    File? foto,

  }) async {

    try {

      final token =
      await getToken();

      var request =
      http.MultipartRequest(

        "PUT",

        Uri.parse(
          "$baseUrl/rumah/$id",
        ),

      );

      request.headers[
      "Authorization"
      ] =
      "Bearer $token";

      request.fields[
      "nama_rumah"
      ] =
          namaRumah;

      request.fields[
      "lokasi"
      ] =
          lokasi;

      request.fields[
      "harga"
      ] =
          harga;

      request.fields[
      "deskripsi"
      ] =
          deskripsi;

      if (
      foto != null
      ) {

        request.files.add(

          await http.MultipartFile
              .fromPath(
            "pic",
            foto.path,
          ),

        );

      }

      final response =
      await request.send();

      return
          response.statusCode
              == 200;

    } catch (e) {

      return false;

    }

  }

  Future<bool> deleteRumah(
      int id
      )
  async {

    try {

      final token =
      await getToken();

      final response =
      await http.delete(

        Uri.parse(
          "$baseUrl/rumah/$id",
        ),

        headers: {

          "Authorization":
          "Bearer $token"

        },

      );

      return
          response.statusCode
              == 200;

    } catch (e) {

      return false;

    }

  }

  Future<bool> loginWithFace(
      File image,
  ) async {

    try {

      var request =
          http.MultipartRequest(

        "POST",

        Uri.parse(
          "http://192.168.18.10:5000/recognize-face",
        ),

      );

      request.files.add(

        await http.MultipartFile
            .fromPath(
          "image",
          image.path,
        ),

      );

      final response =
          await request.send();

      final body =
          await response.stream
              .bytesToString();

      if(response.statusCode==200){

        final data =
            jsonDecode(body);

        SharedPreferences prefs =
            await SharedPreferences
                .getInstance();

        await prefs.setString(
          "token",
          data["token"],
        );

        return true;

      }

      return false;

    } catch (e) {

      return false;

    }

  }

  Future<String> sendChat(
      String message,
  ) async {

    try {

      final response =
          await http.post(

        Uri.parse(
          "http://192.168.18.10:5001/chat",
        ),

        headers: {

          "Content-Type":
          "application/json",

        },

        body: jsonEncode({

          "message":
          message,

        }),

      );

      if(response.statusCode == 200){

        final data =
            jsonDecode(
              response.body,
            );

        return data["response"]
            ?? "Tidak ada jawaban";

      }

      return "Server NLP tidak merespon";

    } catch(e){

      return "Error: $e";

    }

  }

}