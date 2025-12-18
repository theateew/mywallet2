import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/transaction_provider.dart';
import '../../providers/theme_provider.dart';
import '../../services/auth_service.dart';
import '../../utils/constants.dart';
import '../transaction/add_transaction_screen.dart';
import '../transaction/transaction_list_screen.dart';
import '../auth/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _authService = AuthService();
  final formatCurrency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ');
  
  // Filter state
  String _selectedCategory = 'All';
  String _selectedSort = 'newest'; // newest, oldest, highest, lowest
  String _selectedPaymentMethod = 'All';
  String _selectedMonth = '';
  DateTime? _startDate;
  DateTime? _endDate;
  String _dateFilterText = 'Pilih';
  String _userName = 'Pengguna';

  @override
  void initState() {
    super.initState();
    final userId = _authService.currentUser?.uid;
    if (userId != null) {
      Provider.of<TransactionProvider>(context, listen: false)
          .loadTransactions(userId);
    }
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final name = await _authService.getCurrentUserName();
    if (name != null) {
      setState(() {
        _userName = name;
      });
    }
  }

  List _getFilteredAndSortedTransactions(List transactions) {
    var filtered = transactions.toList();

    // Filter by category
    if (_selectedCategory != 'All') {
      filtered = filtered
          .where((t) => t.category == _selectedCategory)
          .toList();
    }

    // Filter by payment method
    if (_selectedPaymentMethod != 'All') {
      filtered = filtered
          .where((t) => t.paymentMethod == _selectedPaymentMethod)
          .toList();
    }

    // Filter by date range
    if (_startDate != null && _endDate != null) {
      filtered = filtered
          .where((t) => t.date.isAfter(_startDate!.subtract(const Duration(days: 1))) &&
              t.date.isBefore(_endDate!.add(const Duration(days: 1))))
          .toList();
    }

    // Filter by month
    if (_selectedMonth.isNotEmpty) {
      final parts = _selectedMonth.split('-');
      final year = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      filtered = filtered
          .where((t) => t.date.year == year && t.date.month == month)
          .toList();
    }

    // Sort
    switch (_selectedSort) {
      case 'oldest':
        filtered.sort((a, b) => a.date.compareTo(b.date));
        break;
      case 'highest':
        filtered.sort((a, b) => b.amount.compareTo(a.amount));
        break;
      case 'lowest':
        filtered.sort((a, b) => a.amount.compareTo(b.amount));
        break;
      case 'newest':
      default:
        filtered.sort((a, b) => b.date.compareTo(a.date));
        break;
    }

    return filtered;
  }

  Future<void> _showDateFilterDialog() async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Tanggal'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.calendar_month),
              title: const Text('Pilih Bulan'),
              onTap: () async {
                Navigator.pop(context);
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                  initialDatePickerMode: DatePickerMode.year,
                );
                if (date != null) {
                  setState(() {
                    _selectedMonth = '${date.year}-${date.month}';
                    _startDate = null;
                    _endDate = null;
                    _dateFilterText = DateFormat('MMM yyyy', 'id_ID').format(date);
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.date_range),
              title: const Text('Pilih Range Tanggal'),
              onTap: () async {
                Navigator.pop(context);
                final DateTimeRange? picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                  initialDateRange: _startDate != null && _endDate != null
                      ? DateTimeRange(start: _startDate!, end: _endDate!)
                      : null,
                );
                if (picked != null) {
                  setState(() {
                    _startDate = picked.start;
                    _endDate = picked.end;
                    _selectedMonth = '';
                    _dateFilterText = '${DateFormat('dd/MM', 'id_ID').format(picked.start)} - ${DateFormat('dd/MM', 'id_ID').format(picked.end)}';
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.clear),
              title: const Text('Reset Filter'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _startDate = null;
                  _endDate = null;
                  _selectedMonth = '';
                  _dateFilterText = 'Pilih';
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userId = _authService.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.account_balance_wallet,
              size: 32,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('MyWallet', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text('Selamat datang, $_userName',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal)),
              ],
            ),
          ],
        ),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) => IconButton(
              icon: Icon(
                themeProvider.isDarkMode
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
              onPressed: () => themeProvider.toggleTheme(),
              tooltip: themeProvider.isDarkMode
                  ? 'Mode Terang'
                  : 'Mode Gelap',
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _authService.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          Provider.of<TransactionProvider>(context, listen: false)
              .loadTransactions(userId);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Summary Card
                FutureBuilder<Map<String, double>>(
                  future: Provider.of<TransactionProvider>(context)
                      .getSummary(userId),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final data = snapshot.data!;
                    final balance = data['balance'] ?? 0;
                    final income = data['income'] ?? 0;
                    final expense = data['expense'] ?? 0;

                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.blue[700]!, Colors.blue[400]!],
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            const Text('Saldo Total',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 16)),
                            const SizedBox(height: 8),
                            Text(formatCurrency.format(balance),
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  children: [
                                    const Icon(Icons.arrow_downward,
                                        color: Colors.greenAccent),
                                    const SizedBox(height: 4),
                                    const Text('Pemasukan',
                                        style: TextStyle(color: Colors.white70)),
                                    Text(formatCurrency.format(income),
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                                Column(
                                  children: [
                                    const Icon(Icons.arrow_upward,
                                        color: Colors.redAccent),
                                    const SizedBox(height: 4),
                                    const Text('Pengeluaran',
                                        style: TextStyle(color: Colors.white70)),
                                    Text(formatCurrency.format(expense),
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Filter Controls - Row 1 (Kategori & Urutkan)
                Row(
                  children: [
                    // Category filter
                    SizedBox(
                      width: 160,
                      child: DropdownButtonFormField<String>(
                        value: _selectedCategory,
                        decoration: InputDecoration(
                          labelText: 'Kategori',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                        ),
                        isExpanded: true,
                        items: [
                          const DropdownMenuItem(value: 'All', child: Text('All')),
                          ...AppConstants.incomeCategories
                              .map((cat) =>
                              DropdownMenuItem(value: cat.name, child: Text(cat.name, overflow: TextOverflow.ellipsis)))
                              .toList(),
                          ...AppConstants.expenseCategories
                              .map((cat) =>
                              DropdownMenuItem(value: cat.name, child: Text(cat.name, overflow: TextOverflow.ellipsis)))
                              .toList()
                        ],
                        onChanged: (val) {
                          setState(() => _selectedCategory = val!);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Sort filter
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedSort,
                        decoration: InputDecoration(
                          labelText: 'Urutkan',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'newest', child: Text('Terbaru')),
                          DropdownMenuItem(value: 'oldest', child: Text('Terlama')),
                          DropdownMenuItem(value: 'highest', child: Text('Terbesar')),
                          DropdownMenuItem(value: 'lowest', child: Text('Terkecil')),
                        ],
                        onChanged: (val) {
                          setState(() => _selectedSort = val!);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Filter Controls - Row 2 (Metode & Tanggal)
                Row(
                  children: [
                    // Payment method filter
                    SizedBox(
                      width: 160,
                      child: DropdownButtonFormField<String>(
                        value: _selectedPaymentMethod,
                        decoration: InputDecoration(
                          labelText: 'Metode',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                        ),
                        isExpanded: true,
                        items: [
                          const DropdownMenuItem(value: 'All', child: Text('All')),
                          ...AppConstants.paymentMethods
                              .map((method) =>
                              DropdownMenuItem(value: method.name, child: Text(method.name, overflow: TextOverflow.ellipsis)))
                              .toList()
                        ],
                        onChanged: (val) {
                          setState(() => _selectedPaymentMethod = val!);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Date filter button
                    Expanded(
                      child: GestureDetector(
                        onTap: _showDateFilterDialog,
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Tanggal',
                            prefixIcon: const Icon(Icons.calendar_today),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                          child: Text(
                            _dateFilterText,
                            style: const TextStyle(fontSize: 14),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Recent Transactions
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Transaksi Terbaru',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    TextButton(
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const TransactionListScreen())),
                      child: const Text('Lihat Semua'),
                    ),
                  ],
                ),
                Consumer<TransactionProvider>(
                  builder: (context, provider, _) {
                    if (provider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (provider.transactions.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Text('Belum ada transaksi',
                              style: TextStyle(color: Colors.grey)),
                        ),
                      );
                    }

                    final filtered = _getFilteredAndSortedTransactions(
                        provider.transactions);
                    final recentTransactions = filtered.take(5);

                    if (recentTransactions.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Text('Tidak ada transaksi sesuai filter',
                              style: TextStyle(color: Colors.grey)),
                        ),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: recentTransactions.length,
                      itemBuilder: (context, index) {
                        final transaction =
                            recentTransactions.elementAt(index);
                        final isIncome = transaction.type == 'income';

                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: isIncome
                                  ? Colors.green[100]
                                  : Colors.red[100],
                              child: Text(
                                transaction.categoryIcon,
                                style: const TextStyle(fontSize: 20),
                              ),
                            ),
                            title: Text(transaction.category),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(transaction.description),
                                Text(
                                  transaction.paymentMethod,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  formatCurrency.format(transaction.amount),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isIncome
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                ),
                                Text(
                                  DateFormat('dd MMM yyyy')
                                      .format(transaction.date),
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const AddTransactionScreen())),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Transaksi'),
      ),
    );
  }
}