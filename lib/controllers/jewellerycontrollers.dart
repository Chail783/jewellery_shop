import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Jewellerycontrollers extends GetxController {
  var jewellery = [].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    getJewellery();
  }

  Future<void> getJewellery() async {
    try {
      isLoading(true);
      final response = await http.get(
        Uri.parse("http://localhost/jewelleryshop/fetchjewellery.php"),
      );
      final data = jsonDecode(response.body);

      if (data["success"] == 1) {
        jewellery.value = data["data"];
      }
    } catch (e) {
      print("FETCH ERROR: $e");
    } finally {
      isLoading(false);
    }
  }
}
