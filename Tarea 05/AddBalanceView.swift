//
//  AddBalanceView.swift
//  Tarea 05
//
//  Created by win603 on 29/10/25.
//

import SwiftUI

struct AddBalanceView: View {
    let card: CreditCard
    let currentBalance: Int
    var onConfirm: (Int) -> Void
    
    @Environment(\.dismiss) private var dismiss
    @State private var amountToAdd: Int = 0
    
    let quickValues = [1000, 2000, 3000]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                // Tarjeta
                CreditCardRow(card: card)
                    .frame(height: 180)
                    .padding(.top)
                
                // Cantidad
                VStack(spacing: 5) {
                    Text("JPY \(amountToAdd)")
                        .font(.largeTitle)
                        .bold()
                    
                    Text("Saldo actual JPY \(currentBalance)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                // Botones rápidos
                HStack {
                    ForEach(quickValues, id: \.self) { value in
                        Button("JPY \(value)") {
                            amountToAdd = value
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .padding(.top)
                
                Spacer()
                
                // Teclado numérico
                VStack(spacing: 10) {
                    ForEach([[1,2,3],[4,5,6],[7,8,9]], id: \.self) { row in
                        HStack {
                            ForEach(row, id: \.self) { num in
                                keypadButton("\(num)")
                            }
                        }
                    }
                    
                    HStack {
                        keypadButton("0")
                        keypadButton("⌫", isDelete: true)
                    }
                }
                .font(.title2)
                .padding(.bottom, 30)
                
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Añadir") {
                        onConfirm(amountToAdd)
                        dismiss()
                    }
                    .disabled(amountToAdd == 0)
                }
            }
            .navigationTitle("Añadir saldo")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private func keypadButton(_ text: String, isDelete: Bool = false) -> some View {
        Button {
            if isDelete {
                amountToAdd = amountToAdd / 10
            } else if let number = Int(text) {
                amountToAdd = amountToAdd * 10 + number
            }
        } label: {
            Text(text)
                .frame(maxWidth: .infinity, maxHeight: 45)
        }
    }
}

#Preview {
    AddBalanceView(card: MockCreditCards.cards[0], currentBalance: 14) { _ in }
}
