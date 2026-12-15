import '../abstract_culture.dart';
import '../unit/abstract_month.dart';
import '../unit/abstract_year.dart';
import 'solar_day.dart';
import 'solar_season.dart';
import 'solar_week.dart';
import 'solar_year.dart';

/// 公历月
///
/// Author: 6tail
class SolarMonth extends AbstractMonth {
  static const List<String> names = ['1月', '2月', '3月', '4月', '5月', '6月', '7月', '8月', '9月', '10月', '11月', '12月'];

  /// 每月天数
  static const List<int> days = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];

  SolarMonth(super.year, super.month) {
    validate(year, month);
  }

  static void validate(int year, int month) {
    AbstractCulture.validateRange(month, 1, 12, 'solar month');
    SolarYear.validate(year);
  }

  SolarMonth.fromYm(int year, int month) : this(year, month);

  /// 公历年
  SolarYear getSolarYear() => SolarYear(year);

  @override
  AbstractYear getAbstractYear() => getSolarYear();

  /// 天数（1582年10月只有21天)
  @override
  int getDayCount() {
    if (1582 == year && 10 == month) {
      return 21;
    }
    int d = days[getIndexInYear()];
    //公历闰年2月多一天
    if (2 == month && getSolarYear().isLeap()) {
      d++;
    }
    return d;
  }

  /// 位于当年的索引，0-11
  int getIndexInYear() => month - 1;

  /// 公历季度
  SolarSeason getSeason() => SolarSeason(year, getIndexInYear() ~/ 3);

  @override
  String getName() => names[getIndexInYear()];

  @override
  SolarMonth next(int n) {
    int i = month - 1 + n;
    return SolarMonth((year * 12 + i) ~/ 12, indexOfSize(i, 12) + 1);
  }

  /// 公历周列表
  /// [start]星期几作为一周的开始，1234560分别代表星期一至星期天
  List<SolarWeek> getWeeks(int start) => List.generate(getWeekCount(start), (i) => SolarWeek.fromYm(year, month, i, start));

  /// 公历日列表
  List<SolarDay> getDays() {
    if (1582 == year && 10 == month) {
      List<SolarDay> l = [];
      for (int i = 1; i <= 4; i++) {
        l.add(SolarDay(year, month, i));
      }
      for (int i = 15; i <= 31; i++) {
        l.add(SolarDay(year, month, i));
      }
      return l;
    }
    List<SolarDay> l = [];
    int size = getDayCount();
    for (int i = 1; i <= size; i++) {
      l.add(SolarDay.fromYmd(year, month, i));
    }
    return l;
  }

  /// 本月第1天
  @override
  SolarDay getFirstDay() => SolarDay(year, month, 1);
}
