import 'package:test/test.dart';
import 'package:tyme/tyme.dart';

/// 儒略日测试
///
/// Author: 6tail
void main() {
  group('JulianDay Tests', () {
    test('test0', () {
      expect(SolarDay.fromYmd(2023, 1, 1).getJulianDay().getSolarDay().toString(), '2023年1月1日');
    });

    // 秒四舍五入到60时进位到下一分钟
    test('test1', () {
      expect(SolarTerm.fromIndex(2026, 5).getJulianDay().getSolarTime().toString(), '2026年3月5日 21:59:00');
    });

    test('test2', () {
      expect(SolarTime.fromYmdHms(2026, 3, 10, 12, 0, 0).getLunarHour().getEightChar().toString(), '丙午 辛卯 癸未 戊午');
    });
  });
}
