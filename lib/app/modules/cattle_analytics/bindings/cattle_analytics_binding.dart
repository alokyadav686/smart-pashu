import 'package:cattle_app/app/modules/cattle_analytics/controllers/cattle_analytics_controller.dart';
import 'package:get/get.dart';

class CattleAnalyticsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CattleAnalyticsController>(() => CattleAnalyticsController());
  }
}
