//
//  CreditCardDetailView.swift
//  Tarea 05
//
//  Created by win603 on 24/10/25.
//

import SwiftUI

struct CreditCardDetailView: View {
    let card: CreditCard
    let transactions: [Transaction] = MockTransactions.sample
    
    @State private var showAddBalanceSheet = false
    @State private var currentBalance = 14 // Saldo inicial que puede cambiar

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // Tarjeta
                CreditCardRow(card: card)
                    .padding(.top)
                
                // Saldo y botón
                VStack(alignment: .leading, spacing: 8) {
                    Text("Saldo")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Text("JPY \(currentBalance)")
                            .font(.largeTitle)
                            .bold()
                        
                        Spacer()
                        
                        Button("Añadir saldo") {
                            showAddBalanceSheet = true
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
                .padding(.horizontal)
                
                // Lista de transacciones
                VStack(alignment: .leading, spacing: 10) {
                    Text("Transacciones recientes")
                        .font(.headline)
                        .padding(.bottom, 5)
                    
                    ForEach(transactions) { tx in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(tx.title).bold()
                                    Text(tx.subtitle).font(.caption).foregroundStyle(.secondary)
                                    Text(tx.date).font(.caption2).foregroundStyle(.secondary)
                                }
                                Spacer()
                                Text(tx.amount)
                                    .foregroundColor(tx.isCredit ? .green : .primary)
                                    .bold()
                            }
                            Divider()
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 50)
            }
        }
        .sheet(isPresented: $showAddBalanceSheet) {
            AddBalanceView(card: card, currentBalance: currentBalance) { amountAdded in
                // 🔹 Actualiza el saldo dinámicamente al cerrar la hoja
                currentBalance += amountAdded
            }
        }
        .navigationTitle("Detalles")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    CreditCardDetailView(card: MockCreditCards.cards[0])
}
