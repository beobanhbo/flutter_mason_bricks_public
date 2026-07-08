import 'package:mason/mason.dart';
import 'dart:io';
Future<void> run(HookContext context) async {
  final file = File('android/app/build.gradle.kts');

  if (!file.existsSync()) return;

  const applyLine = 'apply { from("apk.gradle.kts") }';

  final content = await file.readAsString();

  if (!content.contains(applyLine)) {
    await file.writeAsString(
      '$content\n\n$applyLine',
    );
  }
}
