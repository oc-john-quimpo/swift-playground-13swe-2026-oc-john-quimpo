// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct SwiftPlayground {
    static func main() {

        /// Function getValidatedInt
        func getValidatedInt(prompt: String, min: Int, max: Int) -> Int {
            while true {
                print(prompt, terminator: "")
                if let input = readLine(), let value = Int(input) {
                    return value
                }
                print("Invalid choice. Please enter a number between \(min) and \(max).")
            }
        }

        func clearScreen() {
            print("\u{001B}[2J")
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
            Recipe(
                title: "Chicken Adobo",
                ingredients: [
                    RecipeIngredient(quantity: "500", unit: .gram, name: "Chicken Breast"),
                    RecipeIngredient(quantity: "0.5", unit: .cup, name: "Soy sauce"),
                    RecipeIngredient(quantity: "0.33", unit: .cup, name: "White vinegar"),
                    RecipeIngredient(quantity: "4", unit: .whole, name: "Garlic"),
                    RecipeIngredient(quantity: "1", unit: .teaspoon, name: "Black pepper"),
                    RecipeIngredient(quantity: "3", unit: .whole, name: "Bay leaves"),
                ],
                instructions:
                    "1. Marinate chicken in soy sauce and garlic for 20 minutes. 2. Brown chicken in a pan over medium heat. 3. Add vinegar, bay leaves, and pepper; simmer for 25 minutes until tender."
            ),

            Recipe(
                title: "Fried Chicken",
                ingredients: [
                    RecipeIngredient(quantity: "500", unit: .gram, name: "Chicken Drumsticks"),
                    RecipeIngredient(quantity: "1", unit: .cup, name: "Flour"),
                    RecipeIngredient(quantity: "0.5", unit: .cup, name: "Buttermilk"),
                    RecipeIngredient(quantity: "1", unit: .teaspoon, name: "Paprika"),
                    RecipeIngredient(quantity: "1", unit: .teaspoon, name: "Garlic power"),
                    RecipeIngredient(quantity: "500", unit: .milliliter, name: "Vegetable Oil"),
                ],
                instructions:
                    "1. Marinate chicken drumsticks in buttermilk for at least 30 minutes. 2. Mix flour, garlic powder, paprika, salt, and black pepper in a bowl. 3. Dredge each drumstick thoroughly in the seasoned flour mixture. 4. Heat vegetable oil in a deep pan over medium-high heat and fry the chicken for 12 to 15 minutes until golden brown and cooked through."
            ),

            Recipe(
                title: "Pork Adobo",
                ingredients: [
                    RecipeIngredient(quantity: "600", unit: .gram, name: "Pork belly"),
                    RecipeIngredient(quantity: "0.5", unit: .cup, name: "Soy sauce"),
                    RecipeIngredient(quantity: "0.5", unit: .cup, name: "White vinegar"),
                    RecipeIngredient(quantity: "5", unit: .whole, name: "Garlic"),
                    RecipeIngredient(quantity: "1", unit: .tablespoon, name: "Brown sugar"),
                ],
                instructions:
                    "1. Sear pork belly slices until fat renders. 2. Add garlic, soy sauce, and vinegar. 3. Simmer covered for 40 minutes, then stir in brown sugar until glazed."
            ),

            Recipe(
                title: "Yakitori",
                ingredients: [
                    RecipeIngredient(quantity: "400", unit: .gram, name: "Chicken breast"),
                    RecipeIngredient(quantity: "0.25", unit: .cup, name: "Soy sauce"),
                    RecipeIngredient(quantity: "0.25", unit: .cup, name: "Mirin"),
                    RecipeIngredient(quantity: "2", unit: .tablespoon, name: "Sake"),
                    RecipeIngredient(quantity: "1", unit: .tablespoon, name: "Brown sugar"),
                ],
                instructions:
                    "1. Cut chicken into bite-sized pieces and thread onto skewers. 2. Simmer soy sauce, mirin, sake, and sugar to make a Japanese tare glaze. 3. Grill skewers while brushing with glaze until cooked through."
            ),

            Recipe(
                title: "Butter Chicken",
                ingredients: [
                    RecipeIngredient(quantity: "500", unit: .gram, name: "Chicken breast"),
                    RecipeIngredient(quantity: "0.5", unit: .cup, name: "Plain yogurt"),
                    RecipeIngredient(quantity: "1", unit: .tablespoon, name: "Garam masala"),
                    RecipeIngredient(quantity: "1", unit: .teaspoon, name: "Turmeric"),
                    RecipeIngredient(quantity: "1", unit: .teaspoon, name: "Garlic"),
                    RecipeIngredient(quantity: "2", unit: .tablespoon, name: "Butter"),
                    RecipeIngredient(quantity: "1", unit: .cup, name: "Tomato puree"),
                    RecipeIngredient(quantity: "0.5", unit: .cup, name: "Heavy cream"),
                    RecipeIngredient(quantity: "1", unit: .teaspoon, name: "Salt"),
                ],
                instructions:
                    "1. Marinate diced chicken in yogurt, garam masala, turmeric, and minced garlic for 30 minutes. 2. Melt butter in a pan over medium heat and sear the chicken until lightly browned. 3. Pour in tomato puree and salt; simmer for 15 minutes until the chicken is cooked through. 4. Stir in heavy cream and simmer for 3 more minutes before serving with rice or naan."
            ),
        ]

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

                let choice = getValidatedInt(prompt: "Please enter your choice: ", min: 0, max: 3)

                switch choice {
                case 1:
                    print(viewLastFiveRecipes())
                case 2:
                    print("searchRecipesMenu()")
                case 3:
                    print("addNewRecipe()")
                case 0:
                    print("Goodbye!")
                    isRunning = false
                default:
                    break
                }
            }
        }

        /// Displays up to the 5 most recently added recipes and allows viewing/editing one.
        func viewLastFiveRecipes() {
            print("\n--- LAST 5 ADDED RECIPES ---")
            guard !recipes.isEmpty else {
                print("No recipes stored yet.")
                return
            }

            // get the last 5 recipes newest first
            let recentRecipes = Array(recipes.suffix(5).reversed())

            for (index, recipe) in recentRecipes.enumerated() {
                print("\(index + 1). \(recipe.title)")
            }

            let choice = getValidatedInt(
                prompt: "\nEnter a recipe number to view (or 0 to go back): ",
                min: 0,
                max: recentRecipes.count
            )

            if choice > 0 {
                let selectedTitle = recentRecipes[choice - 1].title
                if let actualIndex = recipes.firstIndex(where: { $0.title == selectedTitle }) {
                    print("display and optionally edit recipe func goes here")
                }
            }
        }
        run()
    }
}
