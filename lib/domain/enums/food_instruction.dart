enum FoodInstruction {
  beforeFood,
  afterFood,
  withFood,
  emptyStomach,
  noInstruction,
}

extension FoodInstructionExtension on FoodInstruction {
  String get displayName {
    switch (this) {
      case FoodInstruction.beforeFood:
        return 'Before Food';
      case FoodInstruction.afterFood:
        return 'After Food';
      case FoodInstruction.withFood:
        return 'With Food';
      case FoodInstruction.emptyStomach:
        return 'Empty Stomach';
      case FoodInstruction.noInstruction:
        return 'No Instruction';
    }
  }

  String get shortName {
    switch (this) {
      case FoodInstruction.beforeFood:
        return 'Before Food';
      case FoodInstruction.afterFood:
        return 'After Food';
      case FoodInstruction.withFood:
        return 'With Food';
      case FoodInstruction.emptyStomach:
        return 'Empty Stomach';
      case FoodInstruction.noInstruction:
        return 'No Instruction';
    }
  }

  String get icon {
    switch (this) {
      case FoodInstruction.beforeFood:
        return '🍽️⬅️';
      case FoodInstruction.afterFood:
        return '🍽️➡️';
      case FoodInstruction.withFood:
        return '🍽️';
      case FoodInstruction.emptyStomach:
        return '⚪';
      case FoodInstruction.noInstruction:
        return '➖';
    }
  }

  static FoodInstruction fromString(String value) {
    switch (value.toLowerCase()) {
      case 'before food':
      case 'beforefood':
      case 'before':
        return FoodInstruction.beforeFood;
      case 'after food':
      case 'afterfood':
      case 'after':
        return FoodInstruction.afterFood;
      case 'with food':
      case 'withfood':
      case 'with':
        return FoodInstruction.withFood;
      case 'empty stomach':
      case 'emptystomach':
        return FoodInstruction.emptyStomach;
      default:
        return FoodInstruction.noInstruction;
    }
  }
}