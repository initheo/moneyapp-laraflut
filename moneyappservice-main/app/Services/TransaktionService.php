<?php

namespace App\Services;

use App\Models\Transaction;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

class TransaktionService
{
    public function addTransaction(array $data, ?UploadedFile $file)
    {
        return DB::transaction(function () use ($data, $file) {
            if ($file) {
                $path = $file->store('transactions', 'public');
                $data['image'] = $path;
            }

            $transaction = Transaction::create($data);

            return $transaction;
        });
        // Logic to add a transaction
    }

    //get all transactions with category relation
    public function getAllTransactions()
    {
        // Ambil semua transaksi dengan relasi kategori
        $transactions = Transaction::with('category')->orderBy('created_at', 'asc')->get();

        // Kembalikan transaksi (array kosong jika tidak ada data)
        return $transactions;
    }

    // get transaction by id with category relation
    public function getTransactionById($id)
    {
        return Transaction::with('category')->findOrFail($id);
    }


    public function updateTransaction(Transaction $transaction, array $data, ?UploadedFile $file)
    {
        return DB::transaction(function () use ($transaction, $data, $file) {
            if ($file) {
                // Delete old image if exists
                if ($transaction->image) {
                    Storage::disk('public')->delete($transaction->image);
                }
                $path = $file->store('transactions', 'public');
                $data['image'] = $path;
            }

            $transaction->update($data);

            return $transaction;
        });
    }

    public function deleteTransaction(Transaction $transaction)
    {
        return DB::transaction(function () use ($transaction) {
            // Delete image if exists
            if ($transaction->image) {
                Storage::disk('public')->delete($transaction->image);
            }

            $transaction->delete();
        });
    }

    public function getTotalIncome()
    {
        return Transaction::whereHas('category', function ($query) {
            $query->where('type', 'income');
        })->sum('amount');
    }

    public function getTotalExpense()
    {
        return Transaction::whereHas('category', function ($query) {
            $query->where('type', 'expense');
        })->sum('amount');
    }

    public function getBalance()
    {
        $income = $this->getTotalIncome();
        $expense = $this->getTotalExpense();

        return $income - $expense;
    }
}
