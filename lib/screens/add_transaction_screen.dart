import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/transaction_model.dart';

class AddTransactionScreen extends StatefulWidget {
  final VoidCallback onTransactionAdded;
  const AddTransactionScreen({super.key, required this.onTransactionAdded});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _categoryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agregar Transacción")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: const InputDecoration(labelText: "Título")),
            TextField(controller: _amountController, decoration: const InputDecoration(labelText: "Monto"), keyboardType: TextInputType.number),
            TextField(controller: _categoryController, decoration: const InputDecoration(labelText: "Categoría")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final tx = TransactionModel(
                  title: _titleController.text,
                  amount: double.parse(_amountController.text),
                  category: _categoryController.text,
                  date: DateTime.now().toString(),
                );
                await DatabaseHelper().insertTransaction(tx);
                widget.onTransactionAdded();
                Navigator.pop(context);
              },
              child: const Text("Guardar"),
            )
          ],
        ),
      ),
    );
  }
}
