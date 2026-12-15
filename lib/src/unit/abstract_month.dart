import 'abstract_day.dart';
import 'abstract_year.dart';
import 'month_unit.dart';

abstract class AbstractMonth extends MonthUnit {
  AbstractMonth(super.year, super.month);

  int getMonthValue() => month;

  int getWeekCount(int start) => (indexOfSize(getFirstDay().getWeek().getIndex() - start, 7) + getDayCount() + 6) ~/ 7;

  @override
  AbstractMonth next(int n);

  int getDayCount() => throw UnsupportedError('getDayCount');

  AbstractDay getFirstDay() => throw UnsupportedError('getFirstDay');

  AbstractYear getAbstractYear() => throw UnsupportedError('getAbstractYear');

  @override
  String toString() => '${getAbstractYear()}${getName()}';
}
