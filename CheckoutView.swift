//
//  CheckoutView.swift
//  CupcakeCorner
//
//  Created by Jazz Siddiqui on 2025-12-02.
//

import SwiftUI

struct CheckoutView: View {
    @Bindable var order: Order
    @State var confirmationTitle = ""
    @State var confirmationMessage = ""
    @State var showConfirmationAlert = false
    
    var body: some View {
        ScrollView {
            VStack {
                AsyncImage(url: URL(string: "https://hws.dev/img/cupcakes@3x.jpg"), scale: 3) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 233)
                
                Text("Cost: \(order.cost, format: .currency(code: "USD"))")
                    .font(.title)
                
                Button("Place Order") {
                    Task {
                        await placeOrder()
                    }
                }
                .padding()
            }
        }
        .navigationTitle(Text("Checkout"))
        .navigationBarTitleDisplayMode(.inline)
        .scrollBounceBehavior(.basedOnSize)
        .onAppear {
            order.userProfile.save()
        }
        .alert(confirmationTitle, isPresented: $showConfirmationAlert) {
            Button("OK") {}
        } message: {
            Text(confirmationMessage)
        }
    }
    
    func placeOrder() async {
        guard let encoded = try? JSONEncoder().encode(order) else {
            print("Failed to encode order")
            return
        }
        
        let url = URL(string: "https://postman-echo.com/post")
        var request = URLRequest(url: url!)
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        
        do {
            let (data, _) = try await URLSession.shared.upload(for: request, from: encoded)
            
            if let decoded = try? JSONDecoder().decode(OrderResponse.self, from: data) {
                let decodedOrder = decoded.json
                alertSuccess(for: decodedOrder)
            } else {
                alertFailure(with: "Order failed to be parsed")
            }
        } catch {
            alertFailure(with: error.localizedDescription)
        }
    }
    
    func alertSuccess(for order: Order) {
        confirmationTitle = "Thank you!"
        confirmationMessage = "Your order for \(order.numberOfCupcakes) \(order.cupcakeFlavor) cupcake\(order.numberOfCupcakes > 1 ? "s" : "") has been placed successfully!"
        showConfirmationAlert = true
    }
    
    func alertFailure(with error: String) {
        confirmationTitle = "Order Failed"
        confirmationMessage = error
        showConfirmationAlert = true
    }
}

#Preview {
    NavigationStack {
        CheckoutView(order: Order())
    }
}
