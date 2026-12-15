import '../features/learn/domain/practice_exercise_model.dart';

/// A problem statement describes the task: the sentence, Input, Output and
/// Constraints. The examples a learner sees are the activity's sample test
/// cases, so they always match the tests. Same rule as the web
/// (codementorai-web/lib/mentor/statementExamples.ts).
///
/// Statements written before this rule still carry a "### Examples" section
/// (sometimes "Example 1" or "Sample Input"). This removes it, up to the next
/// heading of the same or a higher level, so the examples are not shown twice.
String stripStatementExamples(String? description) {
  var out = description ?? '';
  const exampleWords =
      r'(?:examples?|sample\s+(?:input|tests?|cases?)|example\s+\d+)\b';
  final heading = RegExp(
    '^(#{1,6})\\s*$exampleWords[^\\n]*\$',
    caseSensitive: false,
    multiLine: true,
  );
  for (var guard = 0; guard < 10; guard++) {
    final match = heading.firstMatch(out);
    if (match == null) break;
    final level = match.group(1)!.length;
    final afterHeading = match.end;
    final rest = out.substring(afterHeading);
    final next = RegExp(
      '^#{1,$level}\\s+(?!$exampleWords)',
      caseSensitive: false,
      multiLine: true,
    ).firstMatch(rest);
    final before = out.substring(0, match.start).trimRight();
    out = next == null
        ? before
        : '$before\n\n${out.substring(afterHeading + next.start)}';
  }
  return out.trim();
}

/// The sample cases a learner is shown as examples: the ones marked as
/// samples, at most [max]. When none is marked, the first case.
List<TestCaseModel> exampleCases(List<TestCaseModel> cases, {int max = 3}) {
  final samples = cases.where((c) => c.isSample).toList();
  return (samples.isNotEmpty ? samples : cases.take(1).toList())
      .take(max)
      .toList();
}
