import '../unit/abstract_month.dart';
import '../unit/abstract_week.dart';
import '../unit/week_unit.dart';
import 'lunar_day.dart';
import 'lunar_month.dart';

/// 农历周
///
/// Author: 6tail
class LunarWeek extends AbstractWeek {
  LunarWeek(super.year, super.month, super.index, super.start) {
    validate(year, month, index, start);
  }

  static void validate(int year, int month, int index, int start) {
    WeekUnit.validate(index, start);
    LunarMonth m = LunarMonth(year, month);
    if (index >= m.getWeekCount(start)) {
      throw ArgumentError('illegal lunar week index: $index in month: $m');
    }
  }

  LunarWeek.fromYm(int year, int month, int index, int start) : this(year, month, index, start);

  /// 农历月
  LunarMonth getLunarMonth() => LunarMonth(year, month);

  @override
  AbstractMonth getAbstractMonth() => getLunarMonth();

  @override
  String getName() => WeekUnit.names[index];

  @override
  LunarWeek next(int n) {
    var w = super.next(n);
    return LunarWeek(w.year, w.month, w.index, start);
  }

  /// 本周第1天的农历日
  LunarDay getFirstDay() {
    LunarDay firstDay = LunarDay(year, month, 1);
    return firstDay.next(index * 7 - indexOfSize(firstDay.getWeek().getIndex() - start, 7));
  }

  /// 本周农历日列表
  List<LunarDay> getDays() {
    List<LunarDay> l = [];
    LunarDay d = getFirstDay();
    l.add(d);
    for (int i = 1; i < 7; i++) {
      l.add(d.next(i));
    }
    return l;
  }

  @override
  bool operator ==(Object other) {
    return other is LunarWeek && getFirstDay() == other.getFirstDay();
  }

  @override
  int get hashCode => getFirstDay().hashCode;
}
