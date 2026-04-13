class Budget {
  final String id;
  final String categoryId;
  final double monthlyLimit;
  final int month;
  final int year;

  const Budget({
    required this.id,
    required this.categoryId,
    required this.monthlyLimit,
    required this.month,
    required this.year,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category_id': categoryId,
      'monthly_limit': monthlyLimit,
      'month': month,
      'year': year,
    };
  }

  factory Budget.fromMap(Map<String, dynamic> map) {
    return Budget(
      id: map['id'] as String,
      categoryId: map['category_id'] as String,
      monthlyLimit: (map['monthly_limit'] as num).toDouble(),
      month: map['month'] as int,
      year: map['year'] as int,
    );
  }

  Budget copyWith({
    String? id,
    String? categoryId,
    double? monthlyLimit,
    int? month,
    int? year,
  }) {
    return Budget(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      monthlyLimit: monthlyLimit ?? this.monthlyLimit,
      month: month ?? this.month,
      year: year ?? this.year,
    );
  }
}
