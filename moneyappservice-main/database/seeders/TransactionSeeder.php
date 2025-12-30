<?php

namespace Database\Seeders;

use App\Models\Transaction;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class TransactionSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $transactions = [
            // Income transactions
            [
                'category_id' => 1, // Gaji
                'amount' => 5000000,
                'transaction_date' => '2025-12-01',
                'note' => 'Gaji bulan Desember 2025',
            ],
            [
                'category_id' => 2, // Bonus
                'amount' => 1000000,
                'transaction_date' => '2025-12-15',
                'note' => 'Bonus akhir tahun',
            ],
            [
                'category_id' => 3, // Freelance
                'amount' => 750000,
                'transaction_date' => '2025-12-10',
                'note' => 'Proyek website freelance',
            ],
            [
                'category_id' => 4, // Investasi
                'amount' => 500000,
                'transaction_date' => '2025-12-20',
                'note' => 'Dividen saham',
            ],

            // Expense transactions
            [
                'category_id' => 8, // Makanan
                'amount' => 150000,
                'transaction_date' => '2025-12-05',
                'note' => 'Makan siang di restoran',
            ],
            [
                'category_id' => 8, // Makanan
                'amount' => 75000,
                'transaction_date' => '2025-12-08',
                'note' => 'Belanja groceries',
            ],
            [
                'category_id' => 9, // Transportasi
                'amount' => 200000,
                'transaction_date' => '2025-12-03',
                'note' => 'Bensin motor',
            ],
            [
                'category_id' => 9, // Transportasi
                'amount' => 50000,
                'transaction_date' => '2025-12-12',
                'note' => 'Ojol ke kampus',
            ],
            [
                'category_id' => 10, // Belanja
                'amount' => 350000,
                'transaction_date' => '2025-12-18',
                'note' => 'Beli baju baru',
            ],
            [
                'category_id' => 11, // Hiburan
                'amount' => 100000,
                'transaction_date' => '2025-12-22',
                'note' => 'Nonton bioskop',
            ],
            [
                'category_id' => 12, // Tagihan
                'amount' => 450000,
                'transaction_date' => '2025-12-25',
                'note' => 'Bayar listrik dan air',
            ],
            [
                'category_id' => 15, // Pulsa & Internet
                'amount' => 100000,
                'transaction_date' => '2025-12-28',
                'note' => 'Paket internet bulanan',
            ],
        ];

        foreach ($transactions as $transaction) {
            Transaction::create($transaction);
        }
    }
}
