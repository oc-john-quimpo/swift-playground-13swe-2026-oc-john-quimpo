// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct SwiftPlayground {
    static func main() {
/// Function getValidatedInt
        func getValidatedInt(prompt: String, min: Int, max: Int) -> Int {
        while true {
            print(prompt, terminator: "")
            if let input = readLine(), let value = Int(input){
                return value
            }
            print("Invalid choice. Please enter a number between \(min) and \(max).")
        }
    }
}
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

            func run() {
        var isRunning = true
        while isRunning {
            print("\n========================================")
            print("         RECIPE STORAGE SYSTEM")
            print("========================================")
            print("1. View the last 5 added recipes")
            print("2. Search for a recipe")
            print("3. Add a new recipe")
            print("0. Exit")
            
            let choice = getValidatedInt(prompt: "\nEnter a choice: ", min: 0, max: 3)
            
            switch choice {
            case 1:
                viewLastFiveRecipes()
            case 2:
                searchRecipesMenu()
            case 3:
                addNewRecipe()
            case 0:
                print("Goodbye!")
                isRunning = false
            default:
                break
            }
        }
    }
    }
}
