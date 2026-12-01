//
//  BudgetTransactionTests.swift
//  Budgetary
//
//  Created by Phillip Baker on 27/11/2026.
//

import Foundation
import Testing
@testable import Budgetary

@Suite("BudgetTransaction")
struct BudgetTransactionTests {
    struct KindCase: Sendable, CustomTestStringConvertible {
        let description: String
        let amount: Amount
        let isTransfer: Bool
        let isCharge: Bool
        let isPayment: Bool
        let isRefund: Bool

        var testDescription: String { description }
    }

    @Test("Tells charges, payments, refunds and transfers out apart", arguments: [
        KindCase(description: "A charge", amount: .outflow(40), isTransfer: false, isCharge: true, isPayment: false, isRefund: false),
        KindCase(description: "A refund", amount: .inflow(40), isTransfer: false, isCharge: false, isPayment: false, isRefund: true),
        KindCase(description: "A payment", amount: .inflow(40), isTransfer: true, isCharge: false, isPayment: true, isRefund: false),
        KindCase(description: "A transfer out", amount: .outflow(40), isTransfer: true, isCharge: false, isPayment: false, isRefund: false)
    ])
    func classifiesTransaction(_ testCase: KindCase) {
        let payee: Payee = testCase.isTransfer
            ? .transfer(name: "Checking", accountID: ID<BudgetAccount>())
            : .regular(name: "Shop")
        let transaction = BudgetTransaction(
            id: ID<BudgetTransaction>(),
            date: .now,
            memo: "",
            amount: testCase.amount,
            isCleared: false,
            payee: payee,
            category: nil,
            account: TransactionAccount(id: ID<TransactionAccount>(), name: "Credit Card"),
            linkedTransactionID: nil
        )

        #expect(transaction.isTransfer == testCase.isTransfer)
        #expect(transaction.isCharge == testCase.isCharge)
        #expect(transaction.isPayment == testCase.isPayment)
        #expect(transaction.isRefund == testCase.isRefund)
    }
}
