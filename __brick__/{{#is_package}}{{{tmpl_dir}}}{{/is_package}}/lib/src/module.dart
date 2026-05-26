import 'package:an_modules/an_modules.dart';
import 'pages/routes.dart';

class {{name.pascalCase()}} {
  static void registerWith([registrar]) {
    Module.registerModule(
      module: Module(
        name: '{{name}}',
        pages: {{name.pascalCase()}}Routes.pages,
      ),
    );
  }
}
