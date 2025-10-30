//
//  CreditCardViewModel.swift
//  Tarea 05
//
//  Created by win603 on 24/10/25.
//

import SwiftUI

class CreditCardViewModel: ObservableObject {
    @Published var cards: [CreditCard] = []
    
    init() {
        loadCards()
    }

    func loadCards() {
        cards = MockCreditCards.cards
    }
}
#Preview {
    CreditCardListView()
}
