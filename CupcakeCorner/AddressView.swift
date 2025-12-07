//
//  AddressView.swift
//  CupcakeCorner
//
//  Created by Jazz Siddiqui on 2025-12-02.
//

import SwiftUI

struct AddressView: View {
    @Bindable var order: Order
    
    var body: some View {
        Form {
            Section {
                TextField("Name", text: $order.userProfile.name)
                TextField("Address", text: $order.userProfile.address)
                TextField("City", text: $order.userProfile.city)
                TextField("Zip Code", text: $order.userProfile.zipCode)
            }
            
            Section {
                NavigationLink {
                    CheckoutView(order: order)
                } label: {
                    Text("Check Out")
                }
                .disabled(!order.userProfile.hasValidAddress)
            }
        }
        .onSubmit {
            print("TRST")
        }
        .navigationTitle("Delivery Details")
        .navigationBarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    NavigationStack {
        AddressView(order: Order())
    }
}
