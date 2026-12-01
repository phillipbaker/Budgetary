//
//  Activity.swift
//  Budgetary
//
//  Created by Phillip Baker on 19/11/2024.
//

import Foundation

public struct Activity: Equatable, Hashable, Sendable {
    // Stored
    let cashTotal: Decimal
    let creditTotal: Decimal
    let transactions: [BudgetTransaction]
    
    // Derived
    var total: Decimal { cashTotal + creditTotal }
    
    /// - Parameter cashSpentFromCredit: for card charges, the part paid from the card's
    ///   credit balance. That part is cash spending, because nothing is owed for it.
    init(
        transactions: [BudgetTransaction],
        creditCardAccountIDs: Set<ID<TransactionAccount>>,
        cashSpentFromCredit: [ID<BudgetTransaction>: Decimal] = [:]
    ) {
        let isOnCreditCard: (BudgetTransaction) -> Bool = { creditCardAccountIDs.contains($0.account.id) }
        let onCard = transactions.filter(isOnCreditCard)
        let paidFromCredit = onCard.compactMap { cashSpentFromCredit[$0.id] }.reduced

        self.transactions = transactions
        self.creditTotal = onCard.netAmount + paidFromCredit
        self.cashTotal = transactions.filter { !isOnCreditCard($0) }.netAmount - paidFromCredit
    }
}

