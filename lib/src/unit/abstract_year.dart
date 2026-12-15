import 'year_unit.dart';

abstract class AbstractYear extends YearUnit {
  AbstractYear(super.year);

  int getMonthCount() => getLeapMonth() < 1 ? 12 : 13;

  int getLeapMonth() => 0;

  @override
  String getName() => '$year年';

  @override
  AbstractYear next(int n);
}
