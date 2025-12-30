<?php

namespace App\Services;

use App\Models\Categori;
use Illuminate\Support\Facades\DB;

class CategoryService
{



    public function getAllCategories()
    {
        return Categori::orderBy('name', 'asc')->get();
    }

    public function getCategoryIncome()
    {
        return Categori::where('type', 'income')->orderBy('name', 'asc')->get();
    }
    public function getCategoryExpense()
    {
        return Categori::where('type', 'expense')->orderBy('name', 'asc')->get();
    }

    public function createCategory(array $data)
    {
        // check if category with same name and type exists
        $exists = Categori::where('name', $data['name'])
            ->where('type', $data['type'])
            ->exists();

        if ($exists) {
            throw new \InvalidArgumentException('Category with the same name and type already exists');
        }
        return DB::transaction(function () use ($data) {
            return Categori::create($data);
        });
    }


    public function updateCategory(Categori $category, array $data)
    {
        // check if category with same name and type exists excluding current category
        $exists = Categori::where('name', $data['name'])
            ->where('type', $data['type'])
            ->where('id', '!=', $category->id)
            ->exists();

        if ($exists) {
            throw new \InvalidArgumentException('Category with the same name and type already exists');
        }

        return DB::transaction(function () use ($category, $data) {
            $category->update($data);
            return $category;
        });
    }


    public function deleteCategory(Categori $category)
    {
        return DB::transaction(function () use ($category) {
            // Check if category has transactions
            if ($category->transactions()->count() > 0) {
                throw new \Exception('Cannot delete category with existing transactions');
            }

            return $category->delete();
        });
    }
}
