import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/budget.dart';
import '../../data/models/category.dart';
import '../viewmodels/app_viewmodel.dart';

class BudgetsScreen extends StatelessWidget {
  const BudgetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Presupuestos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddBudgetSheet(context),
          ),
        ],
      ),
      body: Consumer<AppViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final expenseCategories = viewModel.expenseCategories;

          if (expenseCategories.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.account_balance_wallet_outlined,
                    size: 64,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No hay presupuestos',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Toca + para agregar uno',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => viewModel.loadBudgets(),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: expenseCategories.length,
              itemBuilder: (context, index) {
                final category = expenseCategories[index];
                final budget = viewModel.getBudgetForCategory(category.id);
                final spent = viewModel.getSpentForCategory(category.id);
                return _BudgetCard(
                  category: category,
                  budget: budget,
                  spent: spent,
                );
              },
            ),
          );
        },
      ),
    );
  }

  void _showAddBudgetSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _AddBudgetSheet(),
    );
  }
}

class _BudgetCard extends StatelessWidget {
  final Category category;
  final Budget? budget;
  final double spent;

  const _BudgetCard({
    required this.category,
    required this.budget,
    required this.spent,
  });

  @override
  Widget build(BuildContext context) {
    final hasBudget = budget != null;
    final limit = budget?.monthlyLimit ?? 0;
    final progress = hasBudget && limit > 0 ? (spent / limit) : 0.0;
    final progressColor = _getProgressColor(progress);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: hexToColor(category.colorBackground),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  category.emoji,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  category.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (hasBudget)
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  onPressed: () => _showEditBudgetSheet(context),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (hasBudget) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                backgroundColor: AppColors.surfaceContainerHigh,
                valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${CurrencyFormatter.format(spent)} de ${CurrencyFormatter.format(limit)} MXN',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ] else
            Text(
              'Sin presupuesto configurado',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
        ],
      ),
    );
  }

  Color _getProgressColor(double progress) {
    if (progress >= 1.0) return AppColors.expense;
    if (progress >= 0.8) return AppColors.warning;
    return AppColors.income;
  }

  void _showEditBudgetSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _AddBudgetSheet(
        editBudget: budget,
        category: category,
      ),
    );
  }
}

class _AddBudgetSheet extends StatefulWidget {
  final Budget? editBudget;
  final Category? category;

  const _AddBudgetSheet({this.editBudget, this.category});

  @override
  State<_AddBudgetSheet> createState() => _AddBudgetSheetState();
}

class _AddBudgetSheetState extends State<_AddBudgetSheet> {
  final _amountController = TextEditingController();
  String? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    if (widget.editBudget != null) {
      _amountController.text = widget.editBudget!.monthlyLimit.toString();
      _selectedCategoryId = widget.editBudget!.categoryId;
    }
    if (widget.category != null) {
      _selectedCategoryId = widget.category!.id;
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<AppViewModel>();
    final categories = viewModel.expenseCategories;
    final isEditing = widget.editBudget != null;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textSecondary.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              isEditing ? 'Editar presupuesto' : 'Nuevo presupuesto',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            if (!isEditing) ...[
              Text(
                'Categoría',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: categories.map((category) {
                  final isSelected = _selectedCategoryId == category.id;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategoryId = category.id),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? hexToColor(category.colorText).withOpacity(0.2)
                            : hexToColor(category.colorBackground),
                        borderRadius: BorderRadius.circular(20),
                        border: isSelected
                            ? Border.all(color: hexToColor(category.colorText), width: 2)
                            : null,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(category.emoji, style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 4),
                          Text(
                            category.name,
                            style: TextStyle(
                              color: hexToColor(category.colorText),
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              'Límite mensual (MXN)',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                hintText: '0.00',
                prefixText: '\$ ',
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveBudget,
                child: Text(isEditing ? 'Actualizar' : 'Guardar'),
              ),
            ),
            if (isEditing) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: _deleteBudget,
                  style: TextButton.styleFrom(foregroundColor: AppColors.expense),
                  child: const Text('Eliminar presupuesto'),
                ),
              ),
            ],
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _saveBudget() {
    if (_amountController.text.isEmpty) return;

    final amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) return;

    final viewModel = context.read<AppViewModel>();

    if (widget.editBudget != null) {
      viewModel.updateBudget(widget.editBudget!.copyWith(monthlyLimit: amount));
    } else if (_selectedCategoryId != null) {
      viewModel.addBudget(
        categoryId: _selectedCategoryId!,
        monthlyLimit: amount,
      );
    }

    Navigator.of(context).pop();
  }

  void _deleteBudget() {
    if (widget.editBudget != null) {
      context.read<AppViewModel>().deleteBudget(widget.editBudget!.id);
    }
    Navigator.of(context).pop();
  }
}
