<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class TransactionResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            //only name and type from category
            'category_name' => $this->category->name,
            'category_type' => $this->category->type,
            'amount' => (float) $this->amount,
            'transaction_date' => $this->transaction_date,
            'note' => $this->note,
            'image' => $this->image ? asset('storage/' . $this->image) : null,
            'created_at' => $this->created_at?->toDateTimeString(),
            'updated_at' => $this->updated_at?->toDateTimeString(),
        ];
    }
}
