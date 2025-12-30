import 'dart:io';

import 'package:money_tracker/data/model/transaction.dart';
import 'package:money_tracker/data/service/HttpService.dart';
import 'package:money_tracker/data/usecase/response/BalanceResponse.dart';
import 'package:money_tracker/data/usecase/response/GetAllTransactionsResponse.dart';


class MoneyRepository {
  final HttpService _httpService = HttpService();

  Future<List<Transaction>> getAllTransactions() async {
    final response = await _httpService.get('transactions');
    if (response.statusCode == 200) {
      final parsed = GetAllTransactionsResponse.fromJson(response.body);
      return parsed.data
          .map((item) => Transaction(
                id: item.id,
                categoryName: item.categoryName,
                categoryType: item.categoryType,
                description: item.note ?? '',
                amount: item.amount,
                date: item.transactionDate,
                image: item.image,
              ))
          .toList();
    } else {
      throw Exception('Failed to load transactions');
    }
  }

  Future<int> insertTransaction(Transaction transaction, {File? image}) async {
    if (image != null) {
      final fields = {
        'category_id': transaction.categoryId.toString(),
        'amount': transaction.amount.toString(),
        'transaction_date': transaction.date,
        'note': transaction.description,
      };
      final response =
          await _httpService.postMultipart('transactions', fields, image: image);
      if (response.statusCode == 201) {
        return 1;
      } else {
        throw Exception('Failed to create transaction');
      }
    } else {
      final body = {
        'category_id': transaction.categoryId,
        'amount': transaction.amount,
        'transaction_date': transaction.date,
        'note': transaction.description,
      };
      final response = await _httpService.post('transactions', body);
      if (response.statusCode == 201) {
        return 1;
      } else {
        throw Exception('Failed to create transaction');
      }
    }
  }

  Future<double> getIncome() async {
    final response = await _httpService.get('transactions/income');
    if (response.statusCode == 200) {
      final parsed = BalanceResponse.fromJson(response.body);
      return parsed.data.totalIncome ?? 0.0;
    } else {
      throw Exception('Failed to load income');
    }
  }

  Future<double> getExpense() async {
    final response = await _httpService.get('transactions/expense');
    if (response.statusCode == 200) {
      final parsed = BalanceResponse.fromJson(response.body);
      return parsed.data.totalExpense ?? 0.0;
    } else {
      throw Exception('Failed to load expense');
    }
  }

  Future<double> getBalance() async {
    final response = await _httpService.get('transactions/balance');
    if (response.statusCode == 200) {
      final parsed = BalanceResponse.fromJson(response.body);
      return parsed.data.balance ?? 0.0;
    } else {
      throw Exception('Failed to load balance');
    }
  }

  Future<int> updateTransaction(int id, Transaction transaction,
      {File? image}) async {
    final fields = {
      'category_id': transaction.categoryId.toString(),
      'amount': transaction.amount.toString(),
      'transaction_date': transaction.date,
      'note': transaction.description,
    };
    final response = await _httpService.postMultipartUpdate(
        'transactions/$id', fields,
        image: image);
    if (response.statusCode == 200) {
      return 1;
    } else {
      throw Exception('Failed to update transaction');
    }
  }

  Future<int> deleteTransaction(int id) async {
    final response = await _httpService.delete('transactions/$id');
    if (response.statusCode == 200) {
      return 1;
    } else {
      throw Exception('Failed to delete transaction');
    }
  }
}
