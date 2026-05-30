<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Category;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class CategoryController extends Controller
{
    public function index(): JsonResponse
    {
        return response()->json([
            'data' => Category::orderBy('category_name')->get(),
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        abort_unless($request->user()?->role === 'admin', 403, 'Only admins can manage categories.');

        $data = $request->validate([
            'category_name' => ['required', 'string', 'max:255', 'unique:categories,category_name'],
        ]);

        return response()->json([
            'message' => 'Category created.',
            'data' => Category::create($data),
        ], 201);
    }

    public function show(Category $category): JsonResponse
    {
        return response()->json([
            'data' => $category->loadCount('announcements'),
        ]);
    }

    public function update(Request $request, Category $category): JsonResponse
    {
        abort_unless($request->user()?->role === 'admin', 403, 'Only admins can manage categories.');

        $data = $request->validate([
            'category_name' => [
                'required',
                'string',
                'max:255',
                Rule::unique('categories', 'category_name')->ignore($category),
            ],
        ]);

        $category->update($data);

        return response()->json([
            'message' => 'Category updated.',
            'data' => $category,
        ]);
    }

    public function destroy(Request $request, Category $category): JsonResponse
    {
        abort_unless($request->user()?->role === 'admin', 403, 'Only admins can manage categories.');

        $category->delete();

        return response()->json([
            'message' => 'Category deleted.',
        ]);
    }
}
