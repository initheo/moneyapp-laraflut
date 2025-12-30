import 'package:flutter/material.dart';
import 'package:money_tracker/data/model/transaction.dart';
import 'package:money_tracker/data/repository/money_repository.dart';
import 'package:money_tracker/presentation/home_page.dart';
import 'package:money_tracker/presentation/update_page.dart';

class DetailPage extends StatefulWidget {
  final Transaction ts;

  const DetailPage({super.key, required this.ts});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final _repo = MoneyRepository();
  bool _isDeleting = false;

  Future<void> _deleteTransaction() async {
    setState(() => _isDeleting = true);
    try {
      await _repo.deleteTransaction(widget.ts.id!);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Berhasil dihapus'),
            backgroundColor: Colors.blue,
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    } catch (e) {
      debugPrint('Failed to delete transaction: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menghapus: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tipe: ${widget.ts.type}'),
            const SizedBox(height: 8),
            Text('Kategori: ${widget.ts.category}'),
            const SizedBox(height: 8),
            Text('Deskripsi: ${widget.ts.description}'),
            const SizedBox(height: 8),
            Text('Jumlah: Rp${widget.ts.amount.toStringAsFixed(2)}'),
            const SizedBox(height: 8),
            Text('Tanggal: ${widget.ts.date}'),
            const SizedBox(height: 8),
            if (widget.ts.image != null && widget.ts.image!.isNotEmpty) ...[
              const Text('Gambar:'),
              const SizedBox(height: 8),
              Image.network(
                widget.ts.image!,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Text('Gagal memuat gambar'),
              ),
              const SizedBox(height: 16),
            ],
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isDeleting ? null : _deleteTransaction,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    child: _isDeleting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Delete'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UpdatePage(ts: widget.ts),
                        ),
                      ).then((_) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const HomePage()),
                        );
                      });
                    },
                    child: const Text('Edit'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
