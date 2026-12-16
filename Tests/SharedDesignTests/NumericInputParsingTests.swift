#if os(iOS)
    import Foundation
    @testable import SharedDesign
    import Testing

    struct NumericInputParsingTests {
        @Test func germanDecimalCommaParses() {
            let value: Double? = NumericInputField<Double>.parse("25,5", formatter: .decimal(locale: "de_DE"))
            #expect(value == 25.5)
        }

        @Test func valuesOfAThousandAndUpParse() {
            let formatter = NumberFormatter.decimal(locale: "en_US")
            #expect(formatter.string(for: 1500.0) == "1500")
            let value: Double? = NumericInputField<Double>.parse("1500", formatter: formatter)
            #expect(value == 1500)
        }

        @Test func integersParseWithoutAFormatter() {
            let value: Int? = NumericInputField<Int>.parse("42", formatter: nil)
            #expect(value == 42)
        }
    }

    private extension NumberFormatter {
        static func decimal(locale identifier: String) -> NumberFormatter {
            let formatter = NumericInputField<Double>.decimalFormatter()
            formatter.locale = Locale(identifier: identifier)
            return formatter
        }
    }
#endif
