import '../../../solar/solar_term.dart';
import '../../../solar/solar_time.dart';
import '../../../unit/second_unit.dart';
import '../../child_limit_info.dart';
import 'lunar_sect2_child_limit_provider.dart';

/// 元亨利贞的童限计算
///
/// Author: 6tail
class China95ChildLimitProvider extends LunarSect2ChildLimitProvider {
  @override
  ChildLimitInfo getInfo(SolarTime birthTime, SolarTerm term) {
    SecondUnit t = compute(birthTime, term);
    return next(birthTime, t.getYear(), t.getMonth(), t.getDay(), 0, 0, 0);
  }
}
