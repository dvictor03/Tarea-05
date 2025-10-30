//
//  CreditCardListView.swift
//  Tarea 05
//
//  Created by win603 on 24/10/25.
//

import SwiftUI

struct CreditCardListView: View {
    @StateObject private var viewModel = CreditCardViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(viewModel.cards) { card in
                        NavigationLink {
                            CreditCardDetailView(card: card)
                        } label: {
                            CreditCardRow(card: card)
                        }
                    }
                }
            }
            .navigationTitle("Mis Tarjetas")
        }
    }
}

#Preview {
    CreditCardListView()
}
