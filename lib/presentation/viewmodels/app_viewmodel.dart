import 'package:flutter/foundation.dart' hide Category;
import 'package:uuid/uuid.dart';
import '../../data/models/transaction.dart';
import '../../data/models/category.dart';
import '../../data/models/budget.dart';
import '../../data/models/savings_entry.dart';
import '../../data/services/database_service.dart';
import '../../data/repositories/repositories.dart';

class AppViewModel extends ChangeNotifier {
  final TransactionRepository _transactionRepository;
  final CategoryRepository _categoryRepository;
  final BudgetRepository _budgetRepository;
  final SavingsRepository _savingsRepository;
  final _uuid = const Uuid();

  List<Transaction> _transactions = [];
  List<Category> _categories = [];
  List<Budget> _budgets = [];
  List<SavingsEntry> _savingsEntries = [];
  double _totalSavings = 0;
  int _currentMonth = DateTime.now().month;
  int _currentYear = DateTime.now().year;
  bool _isLoading = false;

  List<Transaction> get transactions => _transactions;
  List<Category> get categories => _categories;
  List<Budget> get budgets => _budgets;
  List<SavingsEntry> get savingsEntries => _savingsEntries;
  double get totalSavings => _totalSavings;
  int get currentMonth => _currentMonth;
  int get currentYear => _currentYear;
  bool get isLoading => _isLoading;

  AppViewModel(DatabaseService databaseService)
      : _transactionRepository = TransactionRepository(databaseService),
        _categoryRepository = CategoryRepository(databaseService),
        _budgetRepository = BudgetRepository(databaseService),
        _savingsRepository = SavingsRepository(databaseService);

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    await loadCategories();
    await loadTransactions();
    await loadBudgets();
    await loadSavings();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadCategories() async {
    _categories = await _categoryRepository.getCategories();
    notifyListeners();
  }

  Future<void> loadTransactions() async {
    _transactions = await _transactionRepository.getTransactions(
      month: _currentMonth,
      year: _currentYear,
    );
    notifyListeners();
  }

  Future<void> loadBudgets() async {
    _budgets = await _budgetRepository.getBudgets(
      month: _currentMonth,
      year: _currentYear,
    );
    notifyListeners();
  }

  Future<void> loadSavings() async {
    _savingsEntries = await _savingsRepository.getSavingsEntries();
    _totalSavings = await _savingsRepository.getTotalSavings();
    notifyListeners();
  }

  Future<void> addSavingsEntry({
    required double amount,
    String? description,
    DateTime? date,
  }) async {
    final entry = SavingsEntry(
      id: _uuid.v4(),
      amount: amount,
      description: description,
      date: date ?? DateTime.now(),
      createdAt: DateTime.now(),
    );

    await _savingsRepository.addSavingsEntry(entry);
    await loadSavings();
  }

  Future<void> deleteSavingsEntry(String id) async {
    await _savingsRepository.deleteSavingsEntry(id);
    await loadSavings();
  }

  void setMonth(int month, int year) {
    _currentMonth = month;
    _currentYear = year;
    loadTransactions();
    loadBudgets();
  }

  Future<void> addTransaction({
    required TransactionType type,
    required double amount,
    required String categoryId,
    String? description,
    DateTime? date,
  }) async {
    final transaction = Transaction(
      id: _uuid.v4(),
      type: type,
      amount: amount,
      categoryId: categoryId,
      description: description,
      date: date ?? DateTime.now(),
      createdAt: DateTime.now(),
    );

    await _transactionRepository.addTransaction(transaction);
    await loadTransactions();
  }

  Future<void> updateTransaction(Transaction transaction) async {
    await _transactionRepository.updateTransaction(transaction);
    await loadTransactions();
  }

  Future<void> deleteTransaction(String id) async {
    await _transactionRepository.deleteTransaction(id);
    await loadTransactions();
  }

  Future<void> addBudget({
    required String categoryId,
    required double monthlyLimit,
  }) async {
    final budget = Budget(
      id: _uuid.v4(),
      categoryId: categoryId,
      monthlyLimit: monthlyLimit,
      month: _currentMonth,
      year: _currentYear,
    );

    await _budgetRepository.addBudget(budget);
    await loadBudgets();
  }

  Future<void> updateBudget(Budget budget) async {
    await _budgetRepository.updateBudget(budget);
    await loadBudgets();
  }

  Future<void> deleteBudget(String id) async {
    await _budgetRepository.deleteBudget(id);
    await loadBudgets();
  }

  double get totalIncome => _transactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => _transactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;

  Category? getCategoryById(String id) {
    try {
      return _categories.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  List<Category> get expenseCategories =>
      _categories.where((c) => !c.isIncomeCategory).toList();

  List<Category> get incomeCategories =>
      _categories.where((c) => c.isIncomeCategory).toList();

  double getSpentForCategory(String categoryId) {
    return _transactions
        .where((t) => t.categoryId == categoryId && t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  Budget? getBudgetForCategory(String categoryId) {
    try {
      return _budgets.firstWhere((b) => b.categoryId == categoryId);
    } catch (_) {
      return null;
    }
  }
}
