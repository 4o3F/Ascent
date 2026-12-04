import 'package:ascent/utils/developer_options.dart';
import 'package:get/get.dart';

class ConnectLogic extends GetxController {
  Rx<DeveloperOptionState> developerOptionState =
      DeveloperOptionState.disabled.obs;
  Rx<String> link = "".obs;
  Rx<bool> inProgress = false.obs;
}
