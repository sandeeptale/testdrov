import 'dart:io';

Future<ProcessResult> runFlutter(List<String> args) {
  if (Platform.isWindows) {
    return Process.run('cmd', ['/c', 'flutter', ...args], runInShell: true);
  }
  return Process.run('flutter', args);
}

Future<void> main() async {
  stdout.writeln('Starting Aether Linter...');

  bool passed = true;
  final reportBuffer = StringBuffer()..writeln('# Architecture Report\n');

  // 1. Run flutter analyze
  stdout.writeln('Running flutter analyze...');
  final analyzeResult = await runFlutter(['analyze']);
  final analyzeOut = '${analyzeResult.stdout}${analyzeResult.stderr}'.trim();

  if (analyzeResult.exitCode != 0) {
    passed = false;
    reportBuffer
      ..writeln('## ❌ Code Quality (flutter analyze)')
      ..writeln('Your code has warnings or errors.\n')
      ..writeln('```\n$analyzeOut\n```\n');
  } else {
    reportBuffer
      ..writeln('## ✅ Code Quality (flutter analyze)')
      ..writeln('Zero warnings and zero errors. Great job.\n');
  }

  // 2. Run concurrency test
  stdout.writeln('Running concurrency test...');
  final testResult = await runFlutter(['test', 'test/raid_concurrency_test.dart', '--reporter', 'compact']);
  final testOut = '${testResult.stdout}${testResult.stderr}'.trim();

  if (testResult.exitCode != 0) {
    passed = false;
    reportBuffer
      ..writeln('## ❌ Concurrency Test')
      ..writeln('The concurrency test failed. Make sure your RaidService handles race conditions.\n')
      ..writeln('```\n$testOut\n```\n');
  } else {
    reportBuffer
      ..writeln('## ✅ Concurrency Test')
      ..writeln('Concurrency test passed. Your architecture is thread-safe.\n');
  }

  reportBuffer.writeln(passed ? '### Result: PASSED 🎉' : '### Result: FAILED ❌');

  final file = File('ARCHITECTURE_REPORT.md');
  await file.writeAsString(reportBuffer.toString());

  stdout.writeln('Linter finished. See ARCHITECTURE_REPORT.md for details.');

  if (!passed) {
    exit(1);
  }
}
