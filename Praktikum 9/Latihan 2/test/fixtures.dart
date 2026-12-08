const String recipesJson = '''
{
  "recipes": [
    {
      "id": 1,
      "name": "Classic Margherita Pizza",
      "ingredients": [
        "Pizza dough",
        "Tomato sauce",
        "Fresh mozzarella cheese",
        "Fresh basil leaves",
        "Olive oil",
        "Salt and pepper to taste"
      ],
      "instructions": [
        "Preheat the oven to 475°F (245°C).",
        "Roll out the pizza dough and spread tomato sauce evenly.",
        "Top with slices of fresh mozzarella and fresh basil leaves.",
        "Drizzle with olive oil and season with salt and pepper.",
        "Bake in the preheated oven for 12-15 minutes or until the crust is golden brown.",
        "Slice and serve hot."
      ],
      "prepTimeMinutes": 20,
      "cookTimeMinutes": 15,
      "servings": 4,
      "difficulty": "Easy",
      "cuisine": "Italian",
      "caloriesPerServing": 300,
      "tags": ["Pizza", "Italian"],
      "userId": 166,
      "image": "https://cdn.dummyjson.com/recipe-images/1.webp",
      "rating": 4.6,
      "reviewCount": 98,
      "mealType": ["Dinner"]
    },
    {
      "id": 2,
      "name": "Vegetarian Stir-Fry",
      "ingredients": [
        "Tofu, cubed",
        "Broccoli florets",
        "Carrots, sliced",
        "Bell peppers, sliced",
        "Soy sauce",
        "Ginger, minced",
        "Garlic, minced",
        "Sesame oil",
        "Cooked rice for serving"
      ],
      "instructions": [
        "Heat sesame oil in a wok, add ginger and garlic.",
        "Add tofu and cook until golden.",
        "Add vegetables and stir-fry until tender.",
        "Add soy sauce and cook for 2 more minutes.",
        "Serve over cooked rice."
      ],
      "prepTimeMinutes": 15,
      "cookTimeMinutes": 20,
      "servings": 3,
      "difficulty": "Medium",
      "cuisine": "Asian",
      "caloriesPerServing": 250,
      "tags": ["Vegetarian", "Stir-fry"],
      "userId": 143,
      "image": "https://cdn.dummyjson.com/recipe-images/2.webp",
      "rating": 4.7,
      "reviewCount": 26,
      "mealType": ["Lunch"]
    },
    {
      "id": 3,
      "name": "Chocolate Chip Cookies",
      "ingredients": [
        "All-purpose flour",
        "Butter, softened",
        "Brown sugar",
        "White sugar",
        "Eggs",
        "Vanilla extract",
        "Baking soda",
        "Salt",
        "Chocolate chips"
      ],
      "instructions": [
        "Preheat the oven to 350°F (175°C).",
        "Cream butter and sugars, then add eggs and vanilla.",
        "Mix in flour, baking soda and salt.",
        "Fold in chocolate chips.",
        "Scoop onto a baking sheet and bake for 10-12 minutes."
      ],
      "prepTimeMinutes": 15,
      "cookTimeMinutes": 10,
      "servings": 24,
      "difficulty": "Easy",
      "cuisine": "American",
      "caloriesPerServing": 150,
      "tags": ["Cookies", "Dessert"],
      "userId": 34,
      "image": "https://cdn.dummyjson.com/recipe-images/3.webp",
      "rating": 4.9,
      "reviewCount": 12,
      "mealType": ["Snack", "Dessert"]
    }
  ],
  "total": 3,
  "skip": 0,
  "limit": 3
}
''';