import 'dart:io';

import 'package:mason/mason.dart';

void run(HookContext context) {
  final type = context.vars['type'] as String;
  final name = context.vars['name'] as String;

  if (!(type == 'app' || type == 'package' || type == 'project')) {
    throw Exception(
        'Invalid type: $type. Expected "app", "package", or "project".');
  }

  String tmplDir = name;

  if (type == 'app')
    tmplDir = 'apps/$name'; // 激活 app 目录，名字变成用户输入的包名
  else if (type == 'package')
    tmplDir = 'packages/$name'; // 激活 package 目录
  else
    tmplDir = name; // 激活 project 目录

  // 3. 注入变量
  context.vars = {
    ...context.vars,
    'tmpl_dir': tmplDir,
    'is_app': type == 'app',
    'is_package': type == 'package',
    'is_project': type == 'project',
  };
}
