import 'package:get/get.dart';
import 'package:zartek/models/category_model.dart';
import '../services/api_service.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var categories = <CategoryModel>[].obs;
  var selectedIndex = 0.obs;

  Future<void> loadMenu() async {
    try {
      isLoading.value = true;
      categories.value = await ApiService.fetchMenu();
    } finally {
      isLoading.value = false;
    }
  }

  void changeCategory(int index) {
    selectedIndex.value = index;
  }

  List get dishes => categories[selectedIndex.value].dishes;

  @override
  void onInit() {
    super.onInit();
    loadMenu();
  }
}
