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
    }
}
