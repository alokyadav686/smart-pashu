import 'package:cattle_app/app/modules/navigation_bar/controllers/navigation_bar_controller.dart';
import 'package:get/get.dart';

class NavigationBarBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<NavigationBarController>(() => NavigationBarController());
  }
}