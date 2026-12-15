import '../culture/direction.dart';
import '../culture/fetus/fetus_month.dart';
import '../culture/ren/minor_ren.dart';
import '../culture/star/nine/nine_star.dart';
import '../jd/julian_day.dart';
import '../sixtycycle/sixty_cycle.dart';
import '../solar/solar_term.dart';
import '../unit/abstract_leap_month.dart';
import '../unit/abstract_year.dart';
import '../util/shou_xing_util.dart';
import 'lunar_day.dart';
import 'lunar_season.dart';
import 'lunar_week.dart';
import 'lunar_year.dart';

/// 农历月
///
/// Author: 6tail
class LunarMonth extends AbstractLeapMonth {
  static const List<String> names = ['正月', '二月', '三月', '四月', '五月', '六月', '七月', '八月', '九月', '十月', '十一月', '十二月'];

  static final List<List<double>?> _newMoonCache = List<List<double>?>.filled(10001, null);

  LunarMonth(super.year, super.month) {
    validate(year, month);
  }

  static void validate(int year, int month) {
    if (month == 0 || month > 12 || month < -12) {
      throw ArgumentError('illegal lunar month: $month');
    }
    if (month < 0 && -month != LunarYear.fromYear(year).getLeapMonth()) {
      throw ArgumentError('illegal leap month -$month in lunar year $year');
    }
  }

  LunarMonth.fromYm(int year, int month) : this(year, month);

  double _getNewMoon() {
    int m = getIndexInYear();
    List<double>? months = _newMoonCache[year + 1];
    if (months == null) {
      months = List<double>.filled(13, double.nan);
      _newMoonCache[year + 1] = months;
    }
    double v = months[m];
    if (v.isNaN) {
      double dongZhiJd = SolarTerm(year, 0).getCursoryJulianDay();
      double w = ShouXingUtil.calcShuo(dongZhiJd);
      if (w > dongZhiJd) {
        w -= 29.53;
      }
      int offset = 2;
      if (year > 8 && year < 24) {
        offset = 1;
      } else if (LunarYear(year - 1).getLeapMonth() > 10 && year != 239 && year != 240) {
        offset = 3;
      }
      v = w + 29.5306 * (offset + m);
      months[m] = v;
    }
    return v;
  }

  /// 农历年
  LunarYear getLunarYear() => LunarYear(year);

  @override
  AbstractYear getAbstractYear() => getLunarYear();

  /// 天数(大月30天，小月29天)
  @override
  int getDayCount() {
    double w = _getNewMoon();
    return (ShouXingUtil.calcShuo(w + 29.5306) - ShouXingUtil.calcShuo(w)).toInt();
  }

  /// 农历季节
  LunarSeason getSeason() => LunarSeason(month - 1);

  /// 初一的儒略日
  JulianDay getFirstJulianDay() => JulianDay.fromJulianDay(JulianDay.j2000 + ShouXingUtil.calcShuo(_getNewMoon()));

  @override
  String getName() => (leap ? '闰' : '') + names[month - 1];

  @override
  LunarMonth next(int n) {
    var m = super.next(n);
    return LunarMonth(m.year, m.getMonthValue());
  }

  /// 本月的农历日列表
  List<LunarDay> getDays() {
    List<LunarDay> l = [];
    int size = getDayCount();
    int m = getMonthValue();
    for (int i = 1; i <= size; i++) {
      l.add(LunarDay(year, m, i));
    }
    return l;
  }

  /// 初一
  @override
  LunarDay getFirstDay() => LunarDay(year, getMonthValue(), 1);

  /// 以[start]为起始星期(1234560分别代表星期一至星期天)农历周列表
  List<LunarWeek> getWeeks(int start) => List.generate(getWeekCount(start), (i) => LunarWeek(year, getMonthValue(), i, start));

  /// 干支
  SixtyCycle getSixtyCycle() => SixtyCycle.fromIndex(year * 12 + month - 47);

  /// 九星
  NineStar getNineStar() {
    int index = getSixtyCycle().getEarthBranch().getIndex();
    if (index < 2) {
      index += 3;
    }
    return NineStar(27 - getLunarYear().getSixtyCycle().getEarthBranch().getIndex() % 3 * 3 - index);
  }

  /// 太岁方位
  Direction getJupiterDirection() => Direction.monthJupiter(getSixtyCycle());

  /// 逐月胎神
  FetusMonth? getFetus() => FetusMonth.fromLunarMonth(this);

  /// 小六壬
  MinorRen getMinorRen() => MinorRen.fromIndex((month - 1) % 6);
}
