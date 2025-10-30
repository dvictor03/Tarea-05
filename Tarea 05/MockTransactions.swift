//
//  MockTransactions.swift
//  Tarea 05
//
//  Created by win603 on 24/10/25.
//

import SwiftUI

struct MockTransactions {
    static let sample: [Transaction] = [
        Transaction(title: "Narita Airport Terminal 1",
                    subtitle: "De Shinagawa Station → Tranpos",
                    amount: "JPY 1,616",
                    isCredit: false,
                    date: "22/07/25"),
        
        Transaction(title: "Minato, Tokio",
                    subtitle: "Crédito",
                    amount: "+JPY 1,309",
                    isCredit: true,
                    date: "22/07/25"),
        
        Transaction(title: "Shibuya Station",
                    subtitle: "De Machida Station",
                    amount: "JPY 347",
                    isCredit: false,
                    date: "21/07/25"),
        
        Transaction(title: "Mitsubishi UFJ Financial Group",
                    subtitle: "Depósito",
                    amount: "+JPY 10,546",
                    isCredit: true,
                    date: "19/07/25"),
        
        Transaction(title: "Dokkoi Japan Mikasa",
                    subtitle: "Supermercado Japonés",
                    amount: "JPY 2,367",
                    isCredit: false,
                    date: "2/07/25")
    ]
}
