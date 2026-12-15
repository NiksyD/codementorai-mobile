import 'package:codementorai_mobile/src/features/learn/domain/practice_exercise_model.dart';
import 'package:codementorai_mobile/src/utils/statement_examples.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const statement =
      'Write a program that reads two integers and prints their sum.\n\n### Input\nTwo integers.\n\n### Output\nTheir sum.\n\n### Constraints\n- `-1000 <= a, b <= 1000`';

  test('removes a trailing Examples section', () {
    expect(stripStatementExamples('$statement\n\n### Examples\n**Input:**\n```\n10 20\n```'), statement);
  });

  test('keeps a section that follows the examples', () {
    expect(
      stripStatementExamples('### Problem Statement\nAdd.\n\n### Examples\nx\n\n### Notes\nKeep this.'),
      '### Problem Statement\nAdd.\n\n### Notes\nKeep this.',
    );
  });

  test('removes Example 1 / Example 2 sub-headings', () {
    expect(stripStatementExamples('$statement\n\n### Examples\n#### Example 1\nIn: 1\n#### Example 2\nIn: 2'), statement);
  });

  test('leaves a statement without examples alone', () {
    expect(stripStatementExamples(statement), statement);
    expect(stripStatementExamples(null), '');
  });

  test('exampleCases shows sample cases only', () {
    final cases = <TestCaseModel>[
      const TestCaseModel(input: '1', expectedOutput: '1', isSample: false),
      const TestCaseModel(input: '2', expectedOutput: '2'),
    ];
    expect(exampleCases(cases).map((c) => c.input).toList(), <String>['2']);
  });
}
