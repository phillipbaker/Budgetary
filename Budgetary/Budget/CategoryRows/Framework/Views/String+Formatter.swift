//
//  String+Formatter.swift
//  Budgetary
//
//  Created by Phillip Baker on 17/03/2025.
//

import Foundation

extension String {
    static let formatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.locale = .current
        return formatter
    }()

    /// Parses a locale-formatted amount exactly.
    ///
    /// `NumberFormatter.number(from:)` goes through `Double` (even with
    /// `generatesDecimalNumbers`), so "0.56" would come back as 0.5600000000000001.
    /// The formatter is only used to validate the input; the value itself comes
    /// from `Decimal(string:locale:)`, which parses the digits exactly.
    var decimalValue: Decimal? {
        let rawValue = self.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanedValue = rawValue.replacingOccurrences(of: Self.formatter.currencySymbol, with: "")
        guard Self.formatter.number(from: cleanedValue) != nil else { return nil }
        let ungrouped = cleanedValue.replacingOccurrences(of: Self.formatter.groupingSeparator, with: "")
        return Decimal(string: ungrouped, locale: Self.formatter.locale)
    }
}
