//
//  OrderView.swift
//  CupcakeCorner
//
//  Created by Jazz Siddiqui on 2025-12-02.
//

import SwiftUI

struct OrderView: View {
    @State var order = Order()
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Flavor", selection: $order.cupcakeFlavor) {
                        ForEach(CupcakeFlavor.allCases, id: \.self) { flavor in
                            Text(flavor.rawValue)
                        }
                    }
                    Stepper("Number of Cupcakes: \(order.numberOfCupcakes)", value: $order.numberOfCupcakes, in: 1...20)
                    
                }
                
                Section {
                    Toggle("Enable special order?", isOn: $order.specialOrderEnabled.animation())
                    if order.specialOrderEnabled {
                        Toggle("Gluten-free", isOn: $order.isGlutenFree)
                        Toggle("Add sprinkles", isOn: $order.isSprinkles)
                        Toggle("Add whipped cream", isOn: $order.isWhippedCream)
                    }
                }
                
                Section {
                    NavigationLink(destination: AddressView(order: order)) {
                        Text("Address details")
                    }
                }
            }
            .navigationTitle("Cupcake Corner")
        }
    }
}

#Preview {
    OrderView()
}
