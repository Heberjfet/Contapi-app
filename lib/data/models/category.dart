class Category {
  final String id;
  final String name;
  final String emoji;
  final String colorBackground;
  final String colorText;
  final bool isDefault;
  final bool isIncomeCategory;

  const Category({
    required this.id,
    required this.name,
    required this.emoji,
    required this.colorBackground,
    required this.colorText,
    required this.isDefault,
    required this.isIncomeCategory,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'emoji': emoji,
      'color_background': colorBackground,
      'color_text': colorText,
      'is_default': isDefault ? 1 : 0,
      'is_income_category': isIncomeCategory ? 1 : 0,
    };
  }

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as String,
      name: map['name'] as String,
      emoji: map['emoji'] as String,
      colorBackground: map['color_background'] as String,
      colorText: map['color_text'] as String,
      isDefault: (map['is_default'] as int) == 1,
      isIncomeCategory: (map['is_income_category'] as int) == 1,
    );
  }

  Category copyWith({
    String? id,
    String? name,
    String? emoji,
    String? colorBackground,
    String? colorText,
    bool? isDefault,
    bool? isIncomeCategory,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      colorBackground: colorBackground ?? this.colorBackground,
      colorText: colorText ?? this.colorText,
      isDefault: isDefault ?? this.isDefault,
      isIncomeCategory: isIncomeCategory ?? this.isIncomeCategory,
    );
  }
}

class DefaultCategories {
  static const List<Category> expenseCategories = [
    Category(id: 'cat_comida', name: 'Comida', emoji: '🍔', colorBackground: '#EEF3ED', colorText: '#548164', isDefault: true, isIncomeCategory: false),
    Category(id: 'cat_transporte', name: 'Transporte', emoji: '🚗', colorBackground: '#E9F3F7', colorText: '#487CA5', isDefault: true, isIncomeCategory: false),
    Category(id: 'cat_servicios', name: 'Servicios', emoji: '💡', colorBackground: '#FAF3DD', colorText: '#C29343', isDefault: true, isIncomeCategory: false),
    Category(id: 'cat_entretenimiento', name: 'Entretenimiento', emoji: '🎬', colorBackground: '#F6F3F8', colorText: '#8A67AB', isDefault: true, isIncomeCategory: false),
    Category(id: 'cat_salud', name: 'Salud', emoji: '💊', colorBackground: '#F9F2F5', colorText: '#B35488', isDefault: true, isIncomeCategory: false),
    Category(id: 'cat_educacion', name: 'Educación', emoji: '📚', colorBackground: '#F3EEEE', colorText: '#976D57', isDefault: true, isIncomeCategory: false),
    Category(id: 'cat_shopping', name: 'Shopping', emoji: '🛍️', colorBackground: '#F8ECDF', colorText: '#CC782F', isDefault: true, isIncomeCategory: false),
    Category(id: 'cat_hogar', name: 'Hogar', emoji: '🏠', colorBackground: '#F6F3F8', colorText: '#8A67AB', isDefault: true, isIncomeCategory: false),
    Category(id: 'cat_suscripciones', name: 'Suscripciones', emoji: '📱', colorBackground: '#E9F3F7', colorText: '#487CA5', isDefault: true, isIncomeCategory: false),
    Category(id: 'cat_otros', name: 'Otros', emoji: '💸', colorBackground: '#FAECEC', colorText: '#C4554D', isDefault: true, isIncomeCategory: false),
  ];

  static const List<Category> incomeCategories = [
    Category(id: 'cat_salario', name: 'Salario', emoji: '💼', colorBackground: '#EEF3ED', colorText: '#548164', isDefault: true, isIncomeCategory: true),
    Category(id: 'cat_freelance', name: 'Freelance', emoji: '💰', colorBackground: '#E9F3F7', colorText: '#487CA5', isDefault: true, isIncomeCategory: true),
    Category(id: 'cat_ingreso_extra', name: 'Ingreso Extra', emoji: '🎁', colorBackground: '#FAF3DD', colorText: '#C29343', isDefault: true, isIncomeCategory: true),
    Category(id: 'cat_inversiones', name: 'Inversiones', emoji: '📈', colorBackground: '#F6F3F8', colorText: '#8A67AB', isDefault: true, isIncomeCategory: true),
    Category(id: 'cat_otros_ingresos', name: 'Otros ingresos', emoji: '💵', colorBackground: '#FAECEC', colorText: '#C4554D', isDefault: true, isIncomeCategory: true),
  ];

  static List<Category> get all => [...expenseCategories, ...incomeCategories];
}
