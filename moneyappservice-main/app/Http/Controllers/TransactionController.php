<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreTransactionRequest;
use App\Models\Transaction;
use App\Services\TransaktionService;
use Illuminate\Http\Request;
use App\Http\Resources\TransactionResource;

class TransactionController extends Controller
{
    protected $transactionService;

    public function __construct(TransaktionService $transactionService)
    {
        $this->transactionService = $transactionService;
    }

    /**
     * Get all transactions
     * 
     * Mendapatkan daftar semua transaksi dengan relasi kategori, diurutkan berdasarkan tanggal transaksi terbaru.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Transactions retrieved successfully",
     *   "data": [{
     *     "id": 1,
     *     "category_id": 1,
     *     "category": {"id": 1, "name": "Gaji", "type": "income"},
     *     "amount": 5000000,
     *     "transaction_date": "2025-12-20",
     *     "note": "Gaji bulan Desember",
     *     "image": "http://localhost/storage/transactions/image.jpg"
     *   }]
     * }
     */
    public function index()
    {
        $transactions = $this->transactionService->getAllTransactions();

        return response()->json([
            'status' => 'success',
            'message' => 'Transactions retrieved successfully',
            'data' => TransactionResource::collection($transactions)
        ]);
    }

    /**
     * Create a new transaction
     * 
     * Membuat transaksi baru dengan optional upload gambar (max 2MB).
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 201 {
     *   "status": "success",
     *   "message": "Transaction created successfully",
     *   "data": {
     *     "id": 1,
     *     "category_id": 1,
     *     "amount": 50000,
     *     "transaction_date": "2025-12-20",
     *     "note": "Makan siang",
     *     "image": "http://localhost/storage/transactions/abc.jpg"
     *   }
     * }
     */
    public function store(StoreTransactionRequest $request)
    {
        $transaction = $this->transactionService->addTransaction(
            $request->validated(),
            $request->file('image')
        );

        return response()->json([
            'status' => 'success',
            'message' => 'Transaction created successfully',
            'data' => new TransactionResource($transaction)
        ], 201);
    }

    /**
     * Get transaction by ID
     * 
     * Mendapatkan detail transaksi berdasarkan ID dengan relasi kategori.
     *
     * @param int $id Transaction ID
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Transaction retrieved successfully",
     *   "data": {
     *     "id": 1,
     *     "category_id": 1,
     *     "amount": 50000,
     *     "transaction_date": "2025-12-20",
     *     "note": "Makan siang"
     *   }
     * }
     * 
     * @response 404 {"message": "No query results for model"}
     */
    public function show($id)
    {
        $transaction = $this->transactionService->getTransactionById($id);

        return response()->json([
            'status' => 'success',
            'message' => 'Transaction retrieved successfully',
            'data' => new TransactionResource($transaction)
        ]);
    }

    /**
     * Update a transaction
     * 
     * Mengupdate transaksi yang sudah ada. Gambar lama akan dihapus jika gambar baru diupload.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Transaction updated successfully",
     *   "data": {
     *     "id": 1,
     *     "amount": 75000,
     *     "note": "Updated note"
     *   }
     * }
     */
    public function update(StoreTransactionRequest $request, Transaction $transaction)
    {
        $updated = $this->transactionService->updateTransaction(
            $transaction,
            $request->validated(),
            $request->file('image')
        );

        return response()->json([
            'status' => 'success',
            'message' => 'Transaction updated successfully',
            'data' => new TransactionResource($updated)
        ]);
    }

    /**
     * Delete a transaction
     * 
     * Menghapus transaksi beserta gambar yang terkait jika ada.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Transaction deleted successfully",
     *   "data": null
     * }
     */
    public function destroy(Transaction $transaction)
    {
        $this->transactionService->deleteTransaction($transaction);

        return response()->json([
            'status' => 'success',
            'message' => 'Transaction deleted successfully',
            'data' => null
        ]);
    }

    /**
     * Get total income
     * 
     * Mendapatkan total pemasukan dari semua transaksi dengan kategori income.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Total income retrieved successfully",
     *   "data": {"total_income": 5000000}
     * }
     */
    public function getIncome()
    {
        $income = $this->transactionService->getTotalIncome();

        return response()->json([
            'status' => 'success',
            'message' => 'Total income retrieved successfully',
            'data' => [
                'total_income' => $income
            ]
        ]);
    }

    /**
     * Get total expense
     * 
     * Mendapatkan total pengeluaran dari semua transaksi dengan kategori expense.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Total expense retrieved successfully",
     *   "data": {"total_expense": 1500000}
     * }
     */
    public function getExpense()
    {
        $expense = $this->transactionService->getTotalExpense();

        return response()->json([
            'status' => 'success',
            'message' => 'Total expense retrieved successfully',
            'data' => [
                'total_expense' => $expense
            ]
        ]);
    }

    /**
     * Get current balance
     */
    /**
     * Get current balance
     * 
     * Mendapatkan saldo saat ini (total income - total expense).
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Balance retrieved successfully",
     *   "data": {"balance": 3500000}
     * }
     */
    public function getBalance()
    {
        $balance = $this->transactionService->getBalance();

        return response()->json([
            'status' => 'success',
            'message' => 'Balance retrieved successfully',
            'data' => [
                'balance' => $balance
            ]
        ]);
    }
}
