import 'package:get/get.dart';

class HomepageViewModel extends GetxController {
  RxDouble uploadBtnx = 20.0.obs;
  RxDouble uploadBtny = 20.0.obs;
  updateBtnPossition(double x, double y) {
    uploadBtnx.value = uploadBtnx.value - y;
    uploadBtny.value = uploadBtny.value - x;
  }
}
