import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../db/database_helper.dart';
import '../models/transaction_model.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TransactionModel> _transactions = [];

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    final data = await DatabaseHelper().getTransactions();
    setState(() {
      _transactions = data;
    });

    var box = Hive.box('preferences');
    box.put('last_transactions', _transactions.map((t) => t.toMap()).toList());
  }

  Future<void> _deleteTransaction(int id) async {
    await DatabaseHelper().deleteTransaction(id);
    _loadTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gestión de Gastos")),
      body: ListView.builder(
        itemCount: _transactions.length,
        itemBuilder: (context, index) {
          final tx = _transactions[index];
          return ListTile(
            title: Text(tx.title),
            subtitle: Text("${tx.category} - ${tx.date}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("\$${tx.amount.toStringAsFixed(2)}"),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    _deleteTransaction(tx.id!);
                  },
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  AddTransactionScreen(onTransactionAdded: _loadTransactions),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
