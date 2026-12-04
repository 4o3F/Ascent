import 'package:ascent/global_state.dart';

enum DeveloperOptionState {
  enabled,
  disabled,
  unknown;

  bool get isAvailable => this != DeveloperOptionState.disabled;

  static DeveloperOptionState fromPlatformValue(Object? value) {
    switch (value?.toString()) {
      case 'enabled':
      case 'true':
        return DeveloperOptionState.enabled;
      case 'unknown':
        return DeveloperOptionState.unknown;
      default:
        return DeveloperOptionState.disabled;
    }
  }
}

Future<DeveloperOptionState> getDeveloperOptionState() async {
  try {
    final value =
        await GlobalState.platform.invokeMethod('getDeveloperOptionState');
    return DeveloperOptionState.fromPlatformValue(value);
  } catch (_) {
    return DeveloperOptionState.unknown;
  }
}
