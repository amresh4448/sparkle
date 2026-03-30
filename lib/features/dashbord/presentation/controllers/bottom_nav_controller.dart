
import 'package:get/get.dart';

class BottomNavController extends GetxController {

@override
  void onInit() {
    super.onInit();
    
  }

  var selectedIndex = 0.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}