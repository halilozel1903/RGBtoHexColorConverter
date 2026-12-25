import Foundation

/// A color with red, green, blue and alpha from 0 to 255.
struct RGBColor: Equatable, Sendable {
    var red: UInt8
    var green: UInt8
    var blue: UInt8
    var alpha: UInt8 = 255

    init(red: UInt8, green: UInt8, blue: UInt8, alpha: UInt8 = 255) {
        (self.red, self.green, self.blue, self.alpha) = (red, green, blue, alpha)
    }

    /// Reads FFD700, #FFD700, the short form #FD0, and #FFD700CC with alpha at the end, as CSS does.
    init?(hex: String) {
        var digits = hex.trimmingCharacters(in: .whitespaces)
        if digits.hasPrefix("#") { digits.removeFirst() }
        if digits.count == 3 { digits = digits.map { "\($0)\($0)" }.joined() }
        guard digits.count == 6 || digits.count == 8, digits.allSatisfy(\.isHexDigit),
              let value = UInt32(digits.count == 6 ? digits + "FF" : digits, radix: 16)
        else { return nil }
        self.init(
            red: UInt8(value >> 24),
            green: UInt8(value >> 16 & 0xFF),
            blue: UInt8(value >> 8 & 0xFF),
            alpha: UInt8(value & 0xFF)
        )
    }

    /// #RRGGBB, with two more digits when the color is not opaque.
    var hex: String {
        let parts = alpha == 255 ? [red, green, blue] : [red, green, blue, alpha]
        return "#" + parts.map { ($0 < 16 ? "0" : "") + String($0, radix: 16, uppercase: true) }.joined()
    }

    /// Whether black text is easier to read on the opaque color than white text.
    var isLight: Bool {
        func linear(_ part: UInt8) -> Double {
            let value = Double(part) / 255
            return value <= 0.04045 ? value / 12.92 : pow((value + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue) > 0.179
    }
}
