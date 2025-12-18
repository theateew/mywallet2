import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/transaction_model.dart';
import '../../providers/transaction_provider.dart';
import '../../utils/constants.dart';

class EditTransactionScreen extends StatefulWidget {
  final TransactionModel transaction;

  const EditTransactionScreen({super.key, required this.transaction});

  @override
  State<EditTransactionScreen> createState() => _EditTransactionScreenState();
}

class _EditTransactionScreenState extends State<EditTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _descriptionController;
  late TextEditingController _amountController;

  late String _transactionType;
  late DateTime _selectedDate;
  late CategoryItem _selectedCategory;
  late CategoryItem _selectedPaymentMethod;

  @override
  void initState() {
    super.initState();
    _descriptionController =
        TextEditingController(text: widget.transaction.description);
    _amountController =
        TextEditingController(text: widget.transaction.amount.toString());
    _transactionType = widget.transaction.type;
    _selectedDate = widget.transaction.date;

    final categories = _transactionType == 'income'
        ? AppConstants.incomeCategories
        : AppConstants.expenseCategories;
    _selectedCategory = categories.firstWhere(
      (cat) => cat.name == widget.transaction.category,
      orElse: () => categories[0],
    );

    _selectedPaymentMethod = AppConstants.paymentMethods.firstWhere(
      (method) => method.name == widget.transaction.paymentMethod,
      orElse: () => AppConstants.paymentMethods[0],
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  void _updateTransaction() async {
    if (_formKey.currentState!.validate()) {
      final updatedTransaction = TransactionModel(
        id: widget.transaction.id,
        userId: widget.transaction.userId,
        category: _selectedCategory.name,
        categoryIcon: _selectedCategory.icon,
        description: _descriptionController.text,
        amount: double.parse(_amountController.text),
        type: _transactionType,
        paymentMethod: _selectedPaymentMethod.name,
        date: _selectedDate,
        createdAt: widget.transaction.createdAt,
      );

      await Provider.of<TransactionProvider>(context, listen: false)
          .updateTransaction(updatedTransaction);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Transaksi berhasil diperbarui!'),
          backgroundColor: Colors.blue,
        ),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final categories = _transactionType == 'income'
        ? AppConstants.incomeCategories
        : AppConstants.expenseCategories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Transaksi'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _updateTransaction,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Transaction Type (Read-only indicator)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _transactionType == 'income'
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _transactionType == 'income'
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _transactionType == 'income'
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,
                        color: _transactionType == 'income'
                            ? Colors.green
                            : Colors.red,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _transactionType == 'income'
                            ? 'Pemasukan'
                            : 'Pengeluaran',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _transactionType == 'income'
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Amount Input
                Text('Jumlah',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _amountController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  style:
                      const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    prefixText: 'Rp ',
                    prefixStyle:
                        const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (val) {
                    if (val!.isEmpty) return 'Jumlah tidak boleh kosong';
                    if (double.tryParse(val) == null)
                      return 'Masukkan jumlah yang valid';
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // Category Selection
                Text('Kategori',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected =
                          _selectedCategory.name == category.name;
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: InkWell(
                          onTap: () =>
                              setState(() => _selectedCategory = category),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            width: 80,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? colorScheme.primaryContainer
                                  : colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? colorScheme.primary
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(category.icon,
                                    style: const TextStyle(fontSize: 32)),
                                const SizedBox(height: 4),
                                Text(
                                  category.name,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),

                // Payment Method
                Text('Metode Pembayaran',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: AppConstants.paymentMethods.map((method) {
                    final isSelected =
                        _selectedPaymentMethod.name == method.name;
                    return ChoiceChip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(method.icon),
                          const SizedBox(width: 4),
                          Text(method.name),
                        ],
                      ),
                      selected: isSelected,
                      onSelected: (_) =>
                          setState(() => _selectedPaymentMethod = method),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                // Description
                Text('Deskripsi',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Catatan transaksi...',
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (val) =>
                      val!.isEmpty ? 'Deskripsi tidak boleh kosong' : null,
                ),
                const SizedBox(height: 24),

                // Date Selection
                Text('Tanggal',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                InkWell(
                  onTap: () => _selectDate(context),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.calendar_today, color: colorScheme.primary),
                        const SizedBox(width: 12),
                        Text(
                          '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const Spacer(),
                        Icon(Icons.arrow_forward_ios,
                            size: 16, color: colorScheme.onSurface),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    onPressed: _updateTransaction,
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text('Perbarui Transaksi',
                        style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }
}
