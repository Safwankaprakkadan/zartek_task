import 'package:get/get.dart';
import 'package:zartek/controllers/auth_controller.dart';
import 'package:zartek/controllers/cart_controller.dart';
import 'package:zartek/controllers/home_controller.dart';

class InitialBinding extends Bindings {
@override
void dependencies() {
Get.put(AuthController());
Get.put(HomeController());
Get.put(CartController());
}
}