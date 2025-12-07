//
//  Order.swift
//  CupcakeCorner
//
//  Created by Jazz Siddiqui on 2025-12-02.
//

import Foundation

enum CupcakeFlavor: String, CaseIterable, Codable {
    case vanilla = "Vanilla"
    case strawberry = "Strawberry"
    case chocolate = "Chocolate"
}

@Observable
class Order: Codable {
    var cupcakeFlavor: CupcakeFlavor = .vanilla
    var numberOfCupcakes = 1
    
    var specialOrderEnabled = false {
        didSet {
            if !specialOrderEnabled {
                isGlutenFree = false
                isSprinkles = false
                isWhippedCream = false
            }
        }
    }
    var isGlutenFree = false
    var isSprinkles = false
    var isWhippedCream = false
    
    var userProfile: UserProfile = .init()
    
    struct UserProfile: Codable {
        var name = ""
        var address = ""
        var city = ""
        var zipCode = ""
        
        private static let userProfileKey = "UserProfile"
        
        var hasValidAddress: Bool {
            !name.isEmpty && !address.isEmpty && !city.isEmpty && !zipCode.isEmpty
        }
        
        init() {
            if let savedData = UserDefaults.standard.data(forKey: Self.userProfileKey),
               let decodedAddress = try? JSONDecoder().decode(UserProfile.self, from: savedData) {
                self = decodedAddress
            }
        }
        
        func save() {
            if let data = try? JSONEncoder().encode(self) {
                UserDefaults.standard.set(data, forKey: Self.userProfileKey)
            }
        }
    }
    
    var cost: Decimal {
        var cost: Decimal = 2
        
        switch cupcakeFlavor {
        case .vanilla:
            cost += 1
        case .strawberry:
            cost += 1.5
        case .chocolate:
            cost += 1.75
        }
        
        if isGlutenFree {
            cost += 0.5
        }
        
        if isSprinkles {
            cost += 0.75
        }
        
        if isWhippedCream {
            cost += 1
        }
        
        return cost
    }
    
    
    
    enum CodingKeys: String, CodingKey {
        case _cupcakeFlavor = "cupcakeFlavor"
        case _numberOfCupcakes = "numberOfCupcakes"
        case _specialOrderEnabled = "specialOrderEnabled"
        case _isGlutenFree = "isGlutenFree"
        case _isSprinkles = "isSprinkles"
        case _isWhippedCream = "isWhippedCream"
        case _userProfile = "userProfile"
    }
}

struct OrderResponse: Codable {
    let json: Order
}
