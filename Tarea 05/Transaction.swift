//
//  Transaction.swift
//  Tarea 05
//
//  Created by win603 on 24/10/25.
//

import SwiftUI

struct Transaction: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let amount: String
    let isCredit: Bool
    let date: String
}
