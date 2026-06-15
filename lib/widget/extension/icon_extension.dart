import 'package:pocketo/widget/pkt_icon.dart';

extension PktIconsExtension on PktIcons {
  String get assetPath {
    switch (this) {
      case PktIcons.foods:
        return 'lib/assets/icons/food.svg';
      case PktIcons.plus:
        return 'lib/assets/icons/plus.svg';
      case PktIcons.transport:
        return 'lib/assets/icons/transport.svg';
      case PktIcons.shopping:
        return 'lib/assets/icons/shop.svg';
      case PktIcons.expense:
        return 'lib/assets/icons/expense.svg';
      case PktIcons.income:
        return 'lib/assets/icons/income.svg';
      case PktIcons.drinks:
        return 'lib/assets/icons/drinks.svg';
      case PktIcons.calendar:
        return 'lib/assets/icons/calendar.svg';
      case PktIcons.edit:
        return 'lib/assets/icons/edit.svg';
      case PktIcons.arrowLeftRound:
        return 'lib/assets/icons/arrow_left_round.svg';
      default:
        return 'lib/assets/icons/unknown.svg';
    }
  }
}
