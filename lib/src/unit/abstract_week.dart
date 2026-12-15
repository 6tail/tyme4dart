import 'abstract_month.dart';
import 'week_unit.dart';

abstract class AbstractWeek extends WeekUnit {
  AbstractWeek(super.year, super.month, super.index, super.start);

  AbstractMonth getAbstractMonth() => throw UnsupportedError('getAbstractMonth');

  @override
  AbstractWeek next(int n) {
    int d = index + n;
    AbstractMonth m = getAbstractMonth();
    if (n > 0) {
      int weekCount = m.getWeekCount(start);
      while (d >= weekCount) {
        d -= weekCount;
        m = m.next(1);
        if (m.getFirstDay().getWeek().getIndex() != start) {
          d += 1;
        }
        weekCount = m.getWeekCount(start);
      }
    } else if (n < 0) {
      while (d < 0) {
        if (m.getFirstDay().getWeek().getIndex() != start) {
          d -= 1;
        }
        m = m.next(-1);
        d += m.getWeekCount(start);
      }
    }
    return _AbstractWeekUnit(m.year, m.getMonthValue(), d, start);
  }

  @override
  String toString() => '${getAbstractMonth()}${getName()}';
}

class _AbstractWeekUnit extends AbstractWeek {
  _AbstractWeekUnit(super.year, super.month, super.index, super.start);

  @override
  String getName() => WeekUnit.names[index];
}
