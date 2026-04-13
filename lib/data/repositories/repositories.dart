import '../models/transaction.dart';
import '../models/category.dart';
import '../models/budget.dart';
import '../models/savings_entry.dart';
import '../services/database_service.dart';

class TransactionRepository {
  final DatabaseService _databaseService;

  TransactionRepository(this._databaseService);

  Future<void> addTransaction(Transaction transaction) async {
    await _databaseService.insertTransaction(transaction);
  }

  Future<List<Transaction>> getTransactions({int? month, int? year}) async {
    return await _databaseService.getTransactions(month: month, year: year);
  }

  Future<void> updateTransaction(Transaction transaction) async {
    await _databaseService.updateTransaction(transaction);
  }

  Future<void> deleteTransaction(String id) async {
    await _databaseService.deleteTransaction(id);
  }

  Future<double> getTotalByCategory(String categoryId, int month, int year) async {
    return await _databaseService.getTotalByCategory(categoryId, month, year);
  }

  Future<double> getMonthlyIncome(int month, int year) async {
    final transactions = await getTransactions(month: month, year: year);
    return transactions
        .where((t) => t.type == TransactionType.income)
        .fold<double>(0.0, (sum, t) => sum + t.amount);
  }

  Future<double> getMonthlyExpense(int month, int year) async {
    final transactions = await getTransactions(month: month, year: year);
    return transactions
        .where((t) => t.type == TransactionType.expense)
        .fold<double>(0.0, (sum, t) => sum + t.amount);
  }

  Future<double> getMonthlyBalance(int month, int year) async {
    final income = await getMonthlyIncome(month, year);
    final expense = await getMonthlyExpense(month, year);
    return income - expense;
  }
}

class CategoryRepository {
  final DatabaseService _databaseService;

  CategoryRepository(this._databaseService);

  Future<List<Category>> getCategories() async {
    return await _databaseService.getCategories();
  }

  Future<List<Category>> getExpenseCategories() async {
    final categories = await getCategories();
    return categories.where((c) => !c.isIncomeCategory).toList();
  }

  Future<List<Category>> getIncomeCategories() async {
    final categories = await getCategories();
    return categories.where((c) => c.isIncomeCategory).toList();
  }
}

class BudgetRepository {
  final DatabaseService _databaseService;

  BudgetRepository(this._databaseService);

  Future<void> addBudget(Budget budget) async {
    await _databaseService.insertBudget(budget);
  }

  Future<List<Budget>> getBudgets({int? month, int? year}) async {
    return await _databaseService.getBudgets(month: month, year: year);
  }

  Future<void> updateBudget(Budget budget) async {
    await _databaseService.updateBudget(budget);
  }

  Future<void> deleteBudget(String id) async {
    await _databaseService.deleteBudget(id);
  }
}

class SavingsRepository {
  final DatabaseService _databaseService;

  SavingsRepository(this._databaseService);

  Future<void> addSavingsEntry(SavingsEntry entry) async {
    await _databaseService.insertSavingsEntry(entry);
  }

  Future<List<SavingsEntry>> getSavingsEntries() async {
    return await _databaseService.getSavingsEntries();
  }

  Future<void> deleteSavingsEntry(String id) async {
    await _databaseService.deleteSavingsEntry(id);
  }

  Future<double> getTotalSavings() async {
    return await _databaseService.getTotalSavings();
  }
}
