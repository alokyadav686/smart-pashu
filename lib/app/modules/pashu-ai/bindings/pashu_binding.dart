import 'package:cattle_app/app/modules/pashu-ai/controllers/pashu_controller.dart';
import 'package:get/get.dart';

class PashuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PashuController>(() => PashuController());
  }
}
