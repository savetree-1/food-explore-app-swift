//
//  DataModel.swift
//  Restaurant App
//
//  Created by GEU on 28/01/26.
//
import Foundation

class DataModel{
    private(set) var restaurants: [Restaurant] = []
    private var dishes: [Dish] = []
    
    init(){
        self.dishes = loadSampleDishes()
    }
    public func loadSampleRestaurants() {
        self.restaurants = loadSampleData()
    }
    
    func getRestaurants() -> [Restaurant] {
        return restaurants
    }
    
    func getRestaurantsForCuisine(cuisine: Cuisine) -> [Restaurant]{
        return restaurants.filter{ restaurant in
            restaurant.cuisine.contains(cuisine)
        }
    }
    
    func getCuisines() -> [Cuisine]{
        return Cuisine.allCases
    }
    func getMenuForRestaurant(restaurant: Restaurant) -> [Dish] {
        if !restaurant.dish.isEmpty {
            return restaurant.dish
        }
        return dishes.filter { dish in
            restaurant.cuisine.contains(dish.cuisine)
        }
    }
    
    func loadSampleData() -> [Restaurant] {
        
        var baseRestaurants: [Restaurant] = [
            
            // MARK: - Chinese
            Restaurant(
                id: UUID(),
                name: "China Palace",
                location: "Delhi",
                images: [
                    "china_palace_dining"
                ],
                cuisine: [.chinese],
                dish: []
            ),
            
            Restaurant(
                id: UUID(),
                name: "Dragon Wok",
                location: "Mumbai",
                images: [
                    "china_palace_exterior"
                ],
                cuisine: [.chinese],
                dish: []
            ),
            
            Restaurant(
                id: UUID(),
                name: "Shanghai Express",
                location: "Bangalore",
                images: [
                    "china_palace_interior"
                ],
                cuisine: [.chinese],
                dish: []
            ),
            
            // MARK: - French
            Restaurant(
                id: UUID(),
                name: "Le Francais",
                location: "Chandigarh",
                images: [
                    "le_francais_interior"
                ],
                cuisine: [.french],
                dish: []
            ),
            
            Restaurant(
                id: UUID(),
                name: "Paris Café",
                location: "Pondicherry",
                images: [
                    "le_francais_exterior"
                ],
                cuisine: [.french],
                dish: []
            ),
            
            // MARK: - Italian
            Restaurant(
                id: UUID(),
                name: "La Bella Italia",
                location: "Pune",
                images: [
                    "la_bella_italia_dining",
                    "la_bella_italia_exterior",
                    "la_bella_italia_interior"
                ],
                cuisine: [.italian],
                dish: []
            ),
            
            Restaurant(
                id: UUID(),
                name: "Roma Trattoria",
                location: "Mumbai",
                images: [
                    "roma_trattoria_dining",
                    "roma_trattoria_exterior",
                    "roma_trattoria_interior"
                ],
                cuisine: [.italian],
                dish: []
            ),
            
            Restaurant(
                id: UUID(),
                name: "Pure Italia",
                location: "Delhi",
                images: [
                    "pure_italia_dining",
                    "pure_italia_exterior",
                    "pure_italia_interior"
                ],
                cuisine: [.italian],
                dish: []
            ),
            
            // MARK: - North Indian
            Restaurant(
                id: UUID(),
                name: "Delhi Darbar",
                location: "Delhi",
                images: [
                    "mughlai_mahal_interior"
                ],
                cuisine: [.north_indian],
                dish: []
            ),
            
            Restaurant(
                id: UUID(),
                name: "Punjab Express",
                location: "Amritsar",
                images: [
                    "mughlai_mahal_exterior"
                ],
                cuisine: [.north_indian],
                dish: []
            ),
            
            // MARK: - South Indian
            Restaurant(
                id: UUID(),
                name: "South India Café",
                location: "Chennai",
                images: [
                    "spice_palace_dining"
                ],
                cuisine: [.south_indian],
                dish: []
            ),
            
            // MARK: - Thai
            Restaurant(
                id: UUID(),
                name: "Thai Orchid",
                location: "Goa",
                images: [
                    "thai_orchid_dining",
                    "thai_orchid_exterior",
                    "thai_orchid_interior"
                ],
                cuisine: [.thai],
                dish: []
            )
        ]
        // Assign matching dishes to each restaurant based on cuisine
//        for i in 0..<baseRestaurants.count {
//            let rest = baseRestaurants[i]
//            let matched = dishes.filter { dish in
//                rest.cuisine.contains(dish.cuisine)
//            }
//            baseRestaurants[i].dish = matched
//        }
        // Distribute dishes among restaurants by cuisine so each restaurant gets a subset
        // Build a mapping from cuisine -> restaurant indices that contain that cuisine
        var cuisineToRestaurantIndices: [Cuisine: [Int]] = [:]
        for (index, rest) in baseRestaurants.enumerated() {
            for c in rest.cuisine {
                cuisineToRestaurantIndices[c, default: []].append(index)
            }
        }
        
        // For each cuisine, take all dishes of that cuisine and round-robin assign them
        for (cuisine, restIndices) in cuisineToRestaurantIndices {
            // all dishes that match this cuisine (preserve ordering)
            let cuisineDishes = dishes.filter { $0.cuisine == cuisine }
            let restaurantCount = restIndices.count
            guard restaurantCount > 0 else { continue }
            
            for (repIndex, restIndex) in restIndices.enumerated() {
                var assigned: [Dish] = []
                for (dishIndex, dish) in cuisineDishes.enumerated() {
                    // distribute so restaurants get different items
                    if dishIndex % restaurantCount == repIndex {
                        assigned.append(dish)
                    }
                }
                baseRestaurants[restIndex].dish = assigned
            }
        }
        
        return baseRestaurants
    }
    func loadSampleDishes() -> [Dish] {
        var items: [Dish] = []
        
        // chinese
        items.append(Dish(id: UUID(), name: "Sweet Potato Fries", description: "Crispy chicken in a tangy sweet and sour sauce.", price: 8.99, cuisine: .chinese))
//        items.append(Dish(id: UUID(), name: "Kung Pao Chicken", description: "Spicy stir-fried chicken with peanuts and vegetables.", price: 9.49, cuisine: .chinese))
        items.append(Dish(id: UUID(), name: "Fried Chicken", description: "Fragrant rice wok-fried with fresh vegetables.", price: 6.50, cuisine: .chinese))
        // french
        items.append(Dish(id: UUID(), name: "Bruschetta", description: "Chicken braised with wine, mushrooms and bacon.", price: 15.00, cuisine: .french))
        items.append(Dish(id: UUID(), name: "Arancini", description: "Slow-cooked Provençal vegetable stew.", price: 11.00, cuisine: .french))
        items.append(Dish(id: UUID(), name: "Caesar Salad", description: "Creamy custard with a caramelised sugar top.", price: 6.75, cuisine: .french))
        // italian
        items.append(Dish(id: UUID(), name: "Margherita Pizza", description: "Classic pizza with tomato, mozzarella and basil.", price: 10.99, cuisine: .italian))
        items.append(Dish(id: UUID(), name: "Lasagna Bolognese", description: "Layers of pasta with rich meat sauce and béchamel.", price: 13.50, cuisine: .italian))
        items.append(Dish(id: UUID(), name: "Tiramisu", description: "Coffee-flavoured Italian dessert.", price: 5.99, cuisine: .italian))
        //north indian
        items.append(Dish(id: UUID(), name: "Biryani", description: "Creamy tomato-based chicken curry.", price: 12.50, cuisine: .north_indian))
        items.append(Dish(id: UUID(), name: "Dal Makhani", description: "Slow-cooked lentils in a buttery gravy.", price: 8.99, cuisine: .north_indian))
        items.append(Dish(id: UUID(), name: "Chole Bhature", description: "Leavened flatbread baked in a tandoor.", price: 1.99, cuisine: .north_indian))
        // south indian
        items.append(Dish(id: UUID(), name: "Idli Sambar", description: "Steamed rice cakes served with lentil stew.", price: 5.50, cuisine: .south_indian))
        items.append(Dish(id: UUID(), name: "Minestrone Soup", description: "Crispy rice crepe with spiced potato filling.", price: 6.50, cuisine: .south_indian))
        //thai
        items.append(Dish(id: UUID(), name: "Cannoli", description: "Stir-fried rice noodles with prawns, peanuts and tamarind.", price: 9.99, cuisine: .thai))
        items.append(Dish(id: UUID(), name: "Gelato Trio", description: "Spicy green curry with coconut milk and vegetables.", price: 10.50, cuisine: .thai))
        
        return items
    }
}
