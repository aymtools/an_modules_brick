import 'package:an_modules/an_modules.dart';

class Common {
  static void registerWith([registrar]) {
    Module.registerModule(
      containerId: kCoreContainerId,
      module: Module(
        name: 'common',
        requiredDependencies: ['an_modules_common'],
        initializerExecutor: (context) async {},
      ),
    );
  }
}
