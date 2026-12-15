import '../abstract_culture.dart';
import '../culture/zodiac.dart';
import '../sixtycycle/sixty_cycle.dart';
import '../solar/solar_year.dart';
import '../unit/abstract_traditional_year.dart';
import 'rab_byung_element.dart';
import 'rab_byung_month.dart';

/// 藏历年(公历1027年为藏历元年，第一饶迥火兔年）
///
/// Author: 6tail
class RabByungYear extends AbstractTraditionalYear {
  static void validate(int year) {
    AbstractCulture.validateRange(year, 1027, 9999, 'rab-byung year');
  }

  RabByungYear(super.year) {
    validate(year);
  }

  RabByungYear.fromSixtyCycle(int rabByungIndex, SixtyCycle sixtyCycle) : this(1024 + rabByungIndex * 60 + sixtyCycle.getIndex());

  RabByungYear.fromElementZodiac(int rabByungIndex, RabByungElement element, Zodiac zodiac) : this.fromSixtyCycle(rabByungIndex, SixtyCycle.fromIndex(6 * (element.getIndex() * 2 + zodiac.getIndex() % 2) - 5 * zodiac.getIndex()));

  static RabByungYear fromYear(int year) => RabByungYear(year);

  /// 饶迥序号
  int getRabByungIndex() => (year - 1024) ~/ 60;

  /// 生肖
  Zodiac getZodiac() => getSixtyCycle().getEarthBranch().getZodiac();

  /// 五行
  RabByungElement getElement() => RabByungElement.fromIndex(getSixtyCycle().getHeavenStem().getElement().getIndex());

  @override
  String getName() {
    int n = getRabByungIndex() + 1;
    const String d = '零一二三四五六七八九';
    String s = n > 99 ? '${d[n ~/ 100]}百' : '';
    n %= 100;
    String middle;
    if (n == 0) {
      middle = s;
    } else if (n < 10) {
      middle = s + (s.isEmpty ? '' : '零') + d[n];
    } else {
      String tens = n < 20 ? (s.isEmpty ? '' : '一') : d[n ~/ 10];
      String units = n % 10 > 0 ? d[n % 10] : '';
      middle = '$s${tens}十$units';
    }
    return '第$middle饶迥${getElement()}${getZodiac()}年';
  }

  @override
  RabByungYear next(int n) => RabByungYear(year + n);

  @override
  int getLeapMonth() {
    int y = 1;
    int m = 4;
    int t = 1;
    while (y < year) {
      int i = m + 31 + t;
      y += 2;
      m = i - 23;
      if (i > 35) {
        y += 1;
        m -= 12;
      }
      t = 1 - t;
    }
    return y == year ? m : 0;
  }

  /// 公历年
  SolarYear getSolarYear() => SolarYear(year);

  /// 首月
  RabByungMonth getFirstMonth() => RabByungMonth(year, 1);

  /// 藏历月列表
  List<RabByungMonth> getMonths() {
    List<RabByungMonth> l = [];
    int leapMonth = getLeapMonth();
    for (int i = 1; i < 13; i++) {
      l.add(RabByungMonth(year, i));
      if (i == leapMonth) {
        l.add(RabByungMonth(year, -i));
      }
    }
    return l;
  }
}
