import 'package:flutter_test/flutter_test.dart';
import 'package:moiz_dev_portfolio/links.dart';
import 'package:moiz_dev_portfolio/sections/hero.dart';

void main() {
  test('mailto keeps spaces and symbols readable in mail apps', () {
    expect(
      mailto('Ali & Co', 'Hi there?\nThanks'),
      'mailto:$email?subject=Project%20from%20Ali%20%26%20Co'
      '&body=Hi%20there%3F%0AThanks',
    );
  });

  test('Lahore time is UTC+5 and wraps past midnight', () {
    expect(lahoreTime(DateTime.utc(2026, 1, 1, 21, 7)), '02:07');
    expect(lahoreTime(DateTime.utc(2026, 1, 1, 9, 30)), '14:30');
  });
}
