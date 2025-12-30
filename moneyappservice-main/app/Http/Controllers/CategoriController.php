<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreCategoiRequest;
use App\Models\Categori;
use App\Services\CategoryService;
use Illuminate\Http\Request;
use App\Http\Resources\CategoriResource;

class CategoriController extends Controller
{
    protected $categoryService;

    public function __construct(CategoryService $categoryService)
    {
        $this->categoryService = $categoryService;
    }

    /**
     * Get all categories
     * 
     * Mendapatkan daftar semua kategori, diurutkan berdasarkan nama.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Categories retrieved successfully",
     *   "data": [{
     *     "id": 1,
     *     "name": "Gaji",
     *     "type": "income"
     *   }, {
     *     "id": 2,
     *     "name": "Makanan",
     *     "type": "expense"
     *   }]
     * }
     */
    public function index()
    {
        $categories = $this->categoryService->getAllCategories();

        return response()->json([
            'status' => 'success',
            'message' => 'Categories retrieved successfully',
            'data' => CategoriResource::collection($categories)
        ]);
    }

    /**
     * Create a new category
     * 
     * Membuat kategori baru. Nama kategori harus unik untuk setiap tipe (income/expense).
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 201 {
     *   "status": "success",
     *   "message": "Category created successfully",
     *   "data": {
     *     "id": 1,
     *     "name": "Transport",
     *     "type": "expense"
     *   }
     * }
     * 
     * @response 400 {
     *   "status": "error",
     *   "message": "Category with the same name and type already exists",
     *   "data": null
     * }
     */
    public function store(StoreCategoiRequest $request)
    {
        $category = $this->categoryService->createCategory($request->validated());

        return response()->json([
            'status' => 'success',
            'message' => 'Category created successfully',
            'data' => new CategoriResource($category)
        ], 201);
    }


    /**
     * Update a category
     * 
     * Mengupdate kategori yang sudah ada.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Category updated successfully",
     *   "data": {
     *     "id": 1,
     *     "name": "Transportasi",
     *     "type": "expense"
     *   }
     * }
     */
    public function update(StoreCategoiRequest $request, Categori $category)
    {
        $updated = $this->categoryService->updateCategory($category, $request->validated());

        return response()->json([
            'status' => 'success',
            'message' => 'Category updated successfully',
            'data' => new CategoriResource($updated)
        ]);
    }

    /**
     * Delete a category
     * 
     * Menghapus kategori. Kategori tidak dapat dihapus jika masih memiliki transaksi.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Category deleted successfully",
     *   "data": null
     * }
     * 
     * @response 400 {
     *   "status": "error",
     *   "message": "Cannot delete category with existing transactions",
     *   "data": null
     * }
     */
    public function destroy(Categori $category)
    {
        try {
            $this->categoryService->deleteCategory($category);

            return response()->json([
                'status' => 'success',
                'message' => 'Category deleted successfully',
                'data' => null
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => $e->getMessage(),
                'data' => null
            ], 400);
        }
    }

    /**
     * Get income categories
     * 
     * Mendapatkan daftar kategori dengan tipe income.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Income categories retrieved successfully",
     *   "data": [{
     *     "id": 1,
     *     "name": "Gaji",
     *     "type": "income"
     *   }]
     * }
     */
    public function getIncomeCategories()
    {
        $categories = $this->categoryService->getCategoryIncome();

        return response()->json([
            'status' => 'success',
            'message' => 'Income categories retrieved successfully',
            'data' => CategoriResource::collection($categories)
        ]);
    }

    /**
     * Get expense categories
     * 
     * Mendapatkan daftar kategori dengan tipe expense.
     *
     * @return \Illuminate\Http\JsonResponse
     * 
     * @response 200 {
     *   "status": "success",
     *   "message": "Expense categories retrieved successfully",
     *   "data": [{
     *     "id": 2,
     *     "name": "Makanan",
     *     "type": "expense"
     *   }]
     * }
     */
    public function getExpenseCategories()
    {
        $categories = $this->categoryService->getCategoryExpense();

        return response()->json([
            'status' => 'success',
            'message' => 'Expense categories retrieved successfully',
            'data' => CategoriResource::collection($categories)
        ]);
    }
}
