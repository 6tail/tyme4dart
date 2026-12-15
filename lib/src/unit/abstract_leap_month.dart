import 'abstract_month.dart';
import 'abstract_year.dart';

abstract class AbstractLeapMonth extends AbstractMonth {
  late final bool leap;

  AbstractLeapMonth(int year, int month) : super(year, month.abs()) {
    leap = month < 0;
  }

  bool isLeap() => leap;

  @Deprecated('use getMonthValue()')
  int getMonthWithLeap() => getMonthValue();

  @override
  int getMonthValue() => leap ? -month : month;

  int getIndexInYear() {
    int index = month - 1;
    if (leap) {
      index += 1;
    } else {
      int leapMonth = getAbstractYear().getLeapMonth();
      if (leapMonth > 0 && month > leapMonth) {
        index += 1;
      }
    }
    return index;
  }

  @override
  AbstractLeapMonth next(int n) {
    int ty = year;
    int tm = getMonthValue();
    if (n != 0) {
      int m = getIndexInYear() + 1 + n;
      AbstractYear y = getAbstractYear();
      if (n > 0) {
        int monthCount = y.getMonthCount();
        while (m > monthCount) {
          m -= monthCount;
          y = y.next(1);
          monthCount = y.getMonthCount();
        }
      } else {
        while (m <= 0) {
          y = y.next(-1);
          m += y.getMonthCount();
        }
      }
      bool leapFlag = false;
      int leapMonth = y.getLeapMonth();
      if (leapMonth > 0) {
        if (m == leapMonth + 1) {
          leapFlag = true;
        }
        if (m > leapMonth) {
          m--;
        }
      }
      ty = y.year;
      tm = leapFlag ? -m : m;
    }
    return _AbstractLeapMonthUnit(ty, tm);
  }
}

class _AbstractLeapMonthUnit extends AbstractLeapMonth {
  _AbstractLeapMonthUnit(int year, int month) : super(year, month);

  @override
  String getName() => '';
}
