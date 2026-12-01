// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct SwiftPlayground {
    static func main() {
        /// Standard measurement units
        enum MeasurementUnit: String, CaseIterable {
            case teaspoon = "t"
            case tablespoon = "T"
            case cup = "cup"
            case milliliter = "mL"
            case liter = "L"
            case gram = "g"
            case kilogram = "kg"
            case whole = "whole"
        }

        /// Represents a single ingredient inside a recipe.
        struct RecipeIngredient {
            let quantity: String
            let unit: MeasurementUnit
            let name: String
        }

        /// Represents a complete recipe stored in the recipe bank.
        struct Recipe {
            var title: String
            var ingredients: [RecipeIngredient]
            var instructions: String
        }

        let recipes = [
            Recipe(title: "Chicken Adobo", 
            ingredients: [
            RecipeIngredient(quantity: "500", unit: .gram, name: "Chicken Breast"),
            RecipeIngredient(quantity: "0.5", unit: .cup, name: "Soy sauce"),
            RecipeIngredient(quantity: "0.33", unit: .cup, name: "White vinegar"),
            RecipeIngredient(quantity: "4", unit: .whole, name: "Garlic"),
            RecipeIngredient(quantity: "1", unit: .teaspoon, name: "Black pepper"),
            RecipeIngredient(quantity: "3", unit: .whole, name: "Bay leaves")
            ],
            instructions: "1. Marinate chicken in soy sauce and garlic for 20 minutes. 2. Brown chicken in a pan over medium heat. 3. Add vinegar, bay leaves, and pepper; simmer for 25 minutes until tender.")]

            print(recipes)
    }
}
