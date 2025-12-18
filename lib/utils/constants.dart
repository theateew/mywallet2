class CategoryItem {
  final String name;
  final String icon;

  const CategoryItem({required this.name, required this.icon});
}

class AppConstants {
  // Kategori Pemasukan
  static const List<CategoryItem> incomeCategories = [
    CategoryItem(name: 'Gaji', icon: '💼'),
    CategoryItem(name: 'Bonus', icon: '🎁'),
    CategoryItem(name: 'Investasi', icon: '📈'),
    CategoryItem(name: 'Freelance', icon: '💻'),
    CategoryItem(name: 'Bisnis', icon: '🏪'),
    CategoryItem(name: 'Hadiah', icon: '🎉'),
    CategoryItem(name: 'Lain(pemasukan)', icon: '💰'),
  ];

  // Kategori Pengeluaran
  static const List<CategoryItem> expenseCategories = [
    CategoryItem(name: 'Makan', icon: '🍔'),
    CategoryItem(name: 'Transport', icon: '🚗'),
    CategoryItem(name: 'Belanja', icon: '🛒'),
    CategoryItem(name: 'Tagihan', icon: '📄'),
    CategoryItem(name: 'Kesehatan', icon: '🏥'),
    CategoryItem(name: 'Hiburan', icon: '🎮'),
    CategoryItem(name: 'Pendidikan', icon: '📚'),
    CategoryItem(name: 'Perjalanan', icon: '✈️'),
    CategoryItem(name: 'Lain(pengeluaran)', icon: '💸'),
  ];

  // Metode Pembayaran
  static const List<CategoryItem> paymentMethods = [
    CategoryItem(name: 'Tunai', icon: '💵'),
    CategoryItem(name: 'Transfer Bank', icon: '🏦'),
    CategoryItem(name: 'E-Wallet', icon: '📱'),
    CategoryItem(name: 'Kartu Kredit', icon: '💳'),
    CategoryItem(name: 'QRIS', icon: '📲'),
  ];

  static CategoryItem getCategoryItem(String categoryName, String type) {
    final categories = type == 'income' ? incomeCategories : expenseCategories;
    return categories.firstWhere(
      (cat) => cat.name == categoryName,
      orElse: () => categories.last,
    );
  }

  static CategoryItem getPaymentMethod(String methodName) {
    return paymentMethods.firstWhere(
      (method) => method.name == methodName,
      orElse: () => paymentMethods.first,
    );
  }
}
