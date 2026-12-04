import 'package:ascent/utils/developer_options.dart';
import 'package:get/get.dart';

class HomeLogic extends GetxController {
  Rx<DeveloperOptionState> developerOptionState =
      DeveloperOptionState.disabled.obs;
}
