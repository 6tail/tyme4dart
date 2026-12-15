import '../culture/direction.dart';
import '../culture/star/nine/nine_star.dart';
import '../culture/twenty.dart';
import '../sixtycycle/sixty_cycle.dart';
import 'abstract_year.dart';

abstract class AbstractTraditionalYear extends AbstractYear {
  AbstractTraditionalYear(super.year);

  SixtyCycle getSixtyCycle() => SixtyCycle(year - 4);

  Twenty getTwenty() => Twenty(((year - 1864) / 20).floor());

  NineStar getNineStar() => NineStar(63 + getTwenty().getSixty().getIndex() * 3 - getSixtyCycle().getIndex());

  Direction getJupiterDirection() => Direction([0, 7, 7, 2, 3, 3, 8, 1, 1, 6, 0, 0][getSixtyCycle().getEarthBranch().getIndex()]);
}
