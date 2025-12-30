<?php

use App\Http\Controllers\CategoriController;
use App\Http\Controllers\TransactionController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});

// Transaction Routes
Route::prefix('transactions')->group(function () {
    Route::get('/', [TransactionController::class, 'index']);
    Route::post('/', [TransactionController::class, 'store']);
    Route::get('/income', [TransactionController::class, 'getIncome']);
    Route::get('/expense', [TransactionController::class, 'getExpense']);
    Route::get('/balance', [TransactionController::class, 'getBalance']);
    Route::get('/{id}', [TransactionController::class, 'show']);
    Route::post('/{transaction}', [TransactionController::class, 'update']);
    Route::delete('/{transaction}', [TransactionController::class, 'destroy']);
});

// Category Routes
Route::prefix('categories')->group(function () {
    Route::get('/', [CategoriController::class, 'index']);
    Route::post('/', [CategoriController::class, 'store']);
    Route::put('/{category}', [CategoriController::class, 'update']);
    Route::delete('/{category}', [CategoriController::class, 'destroy']);
    Route::get('/income', [CategoriController::class, 'getIncomeCategories']);
    Route::get('/expense', [CategoriController::class, 'getExpenseCategories']);
});
