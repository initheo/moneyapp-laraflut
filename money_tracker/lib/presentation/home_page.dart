import 'package:flutter/material.dart';
import 'package:money_tracker/data/model/transaction.dart';
import 'package:money_tracker/data/repository/money_repository.dart';
import 'package:money_tracker/presentation/detail_page.dart';
import 'package:money_tracker/presentation/insert_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double? _balance;
  double? _income;
  double? _expense;
  final _repo = MoneyRepository();
  List<Transaction> _transactions = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _getAllTransactions();
  }

  void _getAllTransactions() async {
    setState(() => _isLoading = true);
    try {
      final txs = await _repo.getAllTransactions();
      
      // Calculate income, expense, and balance from transactions
      double totalIncome = 0;
      double totalExpense = 0;
      
      for (var tx in txs) {
        if (tx.type == 'income') {
          totalIncome += tx.amount;
        } else if (tx.type == 'expense') {
          totalExpense += tx.amount;
        }
      }
      
      setState(() {
        _transactions = txs;
        _income = totalIncome;
        _expense = totalExpense;
        _balance = totalIncome - totalExpense;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Failed to load transactions: $e');
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  children: [
                    const Text(
                      "Balance",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      _balance == null
                          ? "Rp0.0"
                          : "Rp${_balance!.toStringAsFixed(2)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(top: 16.0),
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  "Income",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4.0),
                                Text(
                                  _income == null
                                      ? "Rp0.0"
                                      : "Rp${_income!.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 16.0),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(top: 16.0),
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  "Expense",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4.0),
                                Text(
                                  _expense == null
                                      ? "Rp0.0"
                                      : "Rp${_expense!.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Transaksi Terbaru",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  if (_isLoading)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                ],
              ),
              const SizedBox(height: 8.0),
              Expanded(
                child: _transactions.isEmpty && !_isLoading
                    ? const Center(child: Text("Belum ada transaksi"))
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: _transactions.length,
                        itemBuilder: (context, index) {
                          final tx = _transactions[index];
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailPage(ts: tx),
                                ),
                              ).then((_) => _loadData());
                            },
                            child: ListTile(
                              shape: Border(
                                bottom: BorderSide(color: Colors.grey.shade300),
                              ),
                              style: ListTileStyle.list,
                              title: Text(tx.description.isNotEmpty
                                  ? tx.description
                                  : tx.category),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tx.category,
                                    style: TextStyle(
                                      color: tx.type == 'income'
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                                  ),
                                  Text(
                                    tx.date,
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              leading: Icon(
                                tx.type == 'income'
                                    ? Icons.arrow_circle_up
                                    : Icons.arrow_circle_down,
                                color: tx.type == 'income'
                                    ? Colors.green
                                    : Colors.red,
                              ),
                              trailing: Text(
                                "Rp${tx.amount.toStringAsFixed(0)}",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: tx.type == 'income'
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const InsertPage()),
          ).then((_) => _loadData());
        },
        tooltip: 'Add Transaction',
        child: const Icon(Icons.add),
      ),
    );
  }
}
