import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

/// Reads the hardware details shown on the profile screen.
class DeviceInfoService {
  DeviceInfoService(this._deviceInfo);

  final DeviceInfoPlugin _deviceInfo;

  Future<Map<String, String>> read() async {
    try {
      if (Platform.isAndroid) {
        final AndroidDeviceInfo info = await _deviceInfo.androidInfo;
        return <String, String>{
          'model': '${info.manufacturer} ${info.model}',
          'device': info.device,
          'android':
              'Android ${info.version.release} (API ${info.version.sdkInt})',
          'id': info.id,
        };
      }
      if (Platform.isIOS) {
        final IosDeviceInfo info = await _deviceInfo.iosInfo;
        return <String, String>{
          'model': info.utsname.machine,
          'device': info.name,
          'android': 'iOS ${info.systemVersion}',
          'id': info.identifierForVendor ?? '-',
        };
      }
    } on Object {
      return <String, String>{};
    }
    return <String, String>{};
  }
}
