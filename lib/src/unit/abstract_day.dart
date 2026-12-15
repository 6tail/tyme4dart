import '../culture/week.dart';
import 'day_unit.dart';

abstract class AbstractDay extends DayUnit {
  AbstractDay(super.year, super.month, super.day);

  Week getWeek();
}
