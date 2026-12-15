import '../culture/direction.dart';
import '../culture/duty.dart';
import '../culture/fetus/fetus_day.dart';
import '../culture/god.dart';
import '../culture/phase.dart';
import '../culture/phase_day.dart';
import '../culture/ren/minor_ren.dart';
import '../culture/star/nine/nine_star.dart';
import '../culture/star/six/six_star.dart';
import '../culture/star/twelve/twelve_star.dart';
import '../culture/star/twentyeight/twenty_eight_star.dart';
import '../culture/taboo.dart';
import '../culture/week.dart';
import '../festival/lunar_festival.dart';
import '../sixtycycle/sixty_cycle.dart';
import '../sixtycycle/sixty_cycle_day.dart';
import '../sixtycycle/three_pillars.dart';
import '../solar/solar_day.dart';
import '../unit/abstract_day.dart';
import 'lunar_hour.dart';
import 'lunar_month.dart';

/// 农历日
///
/// Author: 6tail
class LunarDay extends AbstractDay {
  static const List<String> names = ['初一', '初二', '初三', '初四', '初五', '初六', '初七', '初八', '初九', '初十', '十一', '十二', '十三', '十四', '十五', '十六', '十七', '十八', '十九', '二十', '廿一', '廿二', '廿三', '廿四', '廿五', '廿六', '廿七', '廿八', '廿九', '三十'];

  /// 使用[year]农历年、[month]农历月(闰月为负)、[day]农历日初始化
  LunarDay(super.year, super.month, super.day) {
    validate(year, month, day);
  }

  static void validate(int year, int month, int day) {
    if (day < 1) {
      throw ArgumentError('illegal lunar day $day');
    }
    LunarMonth m = LunarMonth(year, month);
    if (day > m.getDayCount()) {
      throw ArgumentError('illegal day $day in $m');
    }
  }

  /// 使用[year]农历年、[month]农历月(闰月为负)、[day]农历日初始化
  LunarDay.fromYmd(int year, int month, int day): this(year, month, day);

  /// 农历月
  LunarMonth getLunarMonth() => LunarMonth(year, month);

  @override
  String getName() => names[day - 1];

  @override
  String toString() => '${getLunarMonth()}${getName()}';

  @override
  LunarDay next(int n) => getSolarDay().next(n).getLunarDay();

  /// 是否在[target]指定农历日之前
  bool isBefore(LunarDay target) => getCompareIndex() < target.getCompareIndex();

  /// 是否在[target]指定农历日之后
  bool isAfter(LunarDay target) => getCompareIndex() > target.getCompareIndex();

  /// 星期
  @override
  Week getWeek() => getSolarDay().getWeek();

  /// 干支
  SixtyCycle getSixtyCycle() => SixtyCycle.fromIndex(getLunarMonth().getFirstJulianDay().next(day - 12).day.toInt());

  /// 建除十二值神
  Duty getDuty() => getSixtyCycleDay().getDuty();

  /// 黄道黑道十二神
  TwelveStar getTwelveStar() => getSixtyCycleDay().getTwelveStar();

  /// 九星
  NineStar getNineStar() => getSolarDay().getNineStar();

  /// 太岁方位
  Direction getJupiterDirection() => Direction.dayJupiter(getLunarMonth().getLunarYear().getJupiterDirection(), getSixtyCycle());

  /// 逐日胎神
  FetusDay getFetusDay() => FetusDay.fromLunarDay(this);

  /// 月相第几天
  PhaseDay getPhaseDay() {
    SolarDay today = getSolarDay();
    LunarMonth m = getLunarMonth().next(1);
    Phase p = Phase(m.getYear(), m.getMonthValue(), 0);
    SolarDay d = p.getSolarDay();
    while (d.isAfter(today)) {
      p = p.next(-1);
      d = p.getSolarDay();
    }
    return PhaseDay(p, today.subtract(d));
  }

  /// 月相
  Phase getPhase() => getPhaseDay().getPhase();

  /// 六曜
  SixStar getSixStar() => SixStar((month.abs() + day - 2) % 6);

  /// 公历日
  SolarDay getSolarDay() => getLunarMonth().getFirstJulianDay().next(day - 1).getSolarDay();

  /// 干支日
  SixtyCycleDay getSixtyCycleDay() => getSolarDay().getSixtyCycleDay();

  /// 二十八宿
  TwentyEightStar getTwentyEightStar() => TwentyEightStar.fromDay(getSixtyCycle(), getSolarDay().getWeek());

  /// 农历传统节日
  LunarFestival? getFestival() => LunarFestival.fromYmd(year, month, day);

  /// 当天的农历时辰列表
  List<LunarHour> getHours() {
    List<LunarHour> l = [];
    l.add(LunarHour.fromYmdHms(year, month, day, 0, 0, 0));
    for (int i = 0; i < 24; i += 2) {
      l.add(LunarHour.fromYmdHms(year, month, day, i + 1, 0, 0));
    }
    return l;
  }

  /// 神煞（吉神宜趋、凶神宜忌）
  List<God> getGods() => getSixtyCycleDay().getGods();

  /// 宜
  List<Taboo> getRecommends() => getSixtyCycleDay().getRecommends();

  /// 忌
  List<Taboo> getAvoids() => getSixtyCycleDay().getAvoids();

  /// 小六壬
  MinorRen getMinorRen() => getLunarMonth().getMinorRen().next(day - 1);

  /// 三柱
  ThreePillars getThreePillars() => getSixtyCycleDay().getThreePillars();
}
