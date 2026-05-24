import 'package:an_modules_common/an_modules_common.dart';
import 'package:flutter/material.dart';

void main() {
  runModularApp(
    configs: AppConfigs(
      title: '{{name.pascalCase()}}',
    ),
  );
}
