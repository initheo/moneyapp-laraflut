import 'package:flutter/material.dart';
import 'package:money_tracker/data/model/category.dart';
import 'package:money_tracker/data/model/transaction.dart';
import 'package:money_tracker/data/repository/category_repository.dart';
import 'package:money_tracker/data/repository/money_repository.dart';

class UpdatePage extends StatefulWidget {
  final Transaction ts;

  const UpdatePage({super.key, required this.ts});

  @override
  State<UpdatePage> createState() => _UpdatePageState();
}

class _UpdatePageState extends State<UpdatePage> {
  final _formKey = GlobalKey<FormState>();
  final _descCtr = TextEditingController();
  final _amountCtr = TextEditingController();
  String _type = 'income';
  DateTime _selectedDate = DateTime.now();
  final _repo = MoneyRepository();
  final _categoryRepo = CategoryRepository();

  List<Category> _categories = [];
  Category? _selectedCategory;
  bool _isLoading = false;

  @override
  void dispose() {
    _descCtr.dispose();
    _amountCtr.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _type = widget.ts.type;
    _descCtr.text = widget.ts.description;
    _amountCtr.text = widget.ts.amount.toString();
    try {
      _selectedDate = DateTime.parse(widget.ts.date);
    } catch (e) {
      _selectedDate = DateTime.now();
    }
    _loadCategories();
  }

  void _loadCategories() async {
    setState(() => _isLoading = true);
    try {
      List<Category> cats;
      if (_type == 'income') {
        cats = await _categoryRepo.getIncomeCategories();
      } else {
        cats = await _categoryRepo.getExpenseCategories();
      }
      setState(() {
        _categories = cats;
        // Try to find the matching category
        final match = cats.where((c) => c.name == widget.ts.categoryName);
        if (match.isNotEmpty) {
          _selectedCategory = match.first;
        } else if (cats.isNotEmpty) {
          _selectedCategory = cats.first;
        }
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Failed to load categories: $e');
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih kategori terlebih dahulu')),
      );
      return;
    }

    setState(() => _isLoading = true);

    final amount = double.tryParse(_amountCtr.text) ?? 0.0;
    final dateStr =
        '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';

    final tx = Transaction(
      id: widget.ts.id,
      categoryId: _selectedCategory!.id,
      categoryName: _selectedCategory!.name,
      categoryType: _selectedCategory!.type,
      description: _descCtr.text.trim(),
      amount: amount,
      date: dateStr,
    );

    try {
      await _repo.updateTransaction(widget.ts.id!, tx);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      debugPrint('Failed to update transaction: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal mengupdate: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Tipe'),
                items: const [
                  DropdownMenuItem(value: 'income', child: Text('Income')),
                  DropdownMenuItem(value: 'expense', child: Text('Expense')),
                ],
                onChanged: (v) {
                  setState(() => _type = v ?? 'income');
                  _loadCategories();
                },
              ),
              const SizedBox(height: 12),

              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : DropdownButtonFormField<Category>(
                      decoration: const InputDecoration(labelText: 'Kategori'),
                      initialValue: _selectedCategory,
                      items: _categories
                          .map(
                            (cat) => DropdownMenuItem(
                                value: cat, child: Text(cat.name)),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedCategory = v),
                      validator: (v) => v == null ? 'Pilih kategori' : null,
                    ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _descCtr,
                decoration: const InputDecoration(labelText: 'Deskripsi'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Masukkan deskripsi' : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _amountCtr,
                decoration: const InputDecoration(labelText: 'Nominal'),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Masukkan nominal';
                  final n = double.tryParse(v);
                  if (n == null) return 'Masukkan angka yang valid';
                  if (n <= 0) return 'Nominal harus lebih besar dari 0';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Tanggal: ${_selectedDate.toLocal().toString().split(' ').first}',
                    ),
                  ),
                  TextButton(
                    onPressed: _pickDate,
                    child: const Text('Pilih Tanggal'),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _save,
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Update'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
