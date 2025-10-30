//
//  MockCreditCard.swift
//  Tarea 05
//
//  Created by win603 on 24/10/25.
//

import SwiftUI

struct MockCreditCards {
    static let cards: [CreditCard] = [
        CreditCard(bankName: "BBVA",
                   cardNumber: "**** 8921",
                   holderName: "Luis Flores",
                   backgroundColor: Color.blue),
        
        CreditCard(bankName: "NU",
                   cardNumber: "**** 5567",
                   holderName: "Luis Flores",
                   backgroundColor: Color.purple),
        
        CreditCard(bankName: "Santander",
                   cardNumber: "**** 7456",
                   holderName: "Luis Flores",
                   backgroundColor: Color.red)
    ]
}
