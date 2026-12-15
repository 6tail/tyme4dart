import '../abstract_culture.dart';
import '../unit/abstract_traditional_year.dart';
import 'sixty_cycle.dart';
import 'sixty_cycle_month.dart';

/// 干支年
///
/// Author: 6tail
class SixtyCycleYear extends AbstractTraditionalYear {
  SixtyCycleYear(super.year) {
    AbstractCulture.validateRange(year, -1, 9999, 'sixty cycle year');
  }

  /// 从年初始化（支持-1到9999年）
  SixtyCycleYear.fromYear(int year) : this(year);

  @override
  String getName() => '${getSixtyCycle().getName()}年';

  @override
  SixtyCycleYear next(int n) => SixtyCycleYear(year + n);

  /// 首月（五虎遁）
  SixtyCycleMonth getFirstMonth() => SixtyCycleMonth(this, SixtyCycle.fromIndex(year * 12 - 46));

  /// 干支月列表
  List<SixtyCycleMonth> getMonths() {
    List<SixtyCycleMonth> l = [];
    SixtyCycleMonth m = getFirstMonth();
    l.add(m);
    for (int i = 1; i < 12; i++) {
      l.add(m.next(i));
    }
    return l;
  }
}
