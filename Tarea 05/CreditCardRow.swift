//
//  CreditCardRow.swift
//  Tarea 05
//
//  Created by win603 on 24/10/25.
//

import SwiftUI

struct CreditCardRow: View {
    let card: CreditCard
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 20)
                .fill(card.backgroundColor)
                .frame(height: 200)
                .shadow(radius: 5)

            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text(card.bankName)
                        .font(.title2).bold()
                        .foregroundColor(.white)
                    Spacer()
                }

                Spacer()

                Text(card.cardNumber)
                    .font(.title3).bold()
                    .foregroundColor(.white)

                Text(card.holderName)
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding(20)
        }
        .padding(.horizontal)
    }
}

#Preview {
    CreditCardRow(card: MockCreditCards.cards[0])
}
