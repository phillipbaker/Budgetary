//
//  AssignedPresentation.swift
//  Budgetary
//
//  Created by Phillip Baker on 01/12/2025.
//

import Foundation

public protocol AssignedPresentation: Equatable, Sendable {
    /// Kept as a Decimal (formatted in the view) so editing can start from the exact amount.
    var assignedThisMonth: Decimal { get }
    var assignedLastMonth: String { get }
    var averageAssigned: String { get }
    var valueLastMonth: String { get }
    var averageValue: String { get }
}
