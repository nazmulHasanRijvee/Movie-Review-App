import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/logger/app_logger.dart';
import '../network/endpoints.dart';

class UrlLauncherService extends GetxService {
  Future<void> launchAuthUrl(String requestToken) async {
    String redirectTo = 'redirect_to=cinephiler://auth';

    final authUri = Uri.parse(
      '${Endpoints.oAuthLink}/$requestToken?$redirectTo',
    );

    if (await canLaunchUrl(authUri)) {
      await launchUrl(authUri, mode: LaunchMode.externalApplication);
    } else {
      AppLogger.error("Could not launch $authUri");
    }
  }
}
