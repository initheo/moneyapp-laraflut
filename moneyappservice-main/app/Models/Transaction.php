<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Transaction extends Model
{
    protected $table = 'transaction';

    protected $fillable = [
        'category_id',
        'amount',
        'transaction_date',
        'note',
        'image',
    ];

    public function category()
    {
        return $this->belongsTo(Categori::class, 'category_id');
    }
}
