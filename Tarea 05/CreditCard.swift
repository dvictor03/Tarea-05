//
//  SwiftUIView.swift
//  Tarea 05
//
//  Created by win603 on 24/10/25.
//

import SwiftUI

struct CreditCard: Identifiable {
    let id = UUID()
    let bankName: String
    let cardNumber: String
    let holderName: String
    let backgroundColor: Color
}

