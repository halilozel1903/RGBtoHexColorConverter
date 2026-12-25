import SwiftUI

struct ConverterView: View {
    @State private var color = RGBColor(red: 255, green: 215, blue: 0)
    @State private var hex = "#FFD700"

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Text(color.hex)
                        .font(.largeTitle.bold().monospaced())
                        .foregroundStyle(color.isLight || color.alpha < 128 ? .black : .white)
                        .frame(maxWidth: .infinity, minHeight: 160)
                        .background(Color(color))
                        .background(.white)
                        .listRowInsets(EdgeInsets())
                        .accessibilityIdentifier("result")
                }
                Section("Hex") {
                    TextField("#RRGGBB", text: $hex)
                        .font(.body.monospaced())
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .submitLabel(.done)
                        .accessibilityIdentifier("hex")
                    if RGBColor(hex: hex) == nil {
                        Text("Write 3, 6 or 8 digits from 0 to F.").foregroundStyle(.red)
                    }
                }
                Section("RGB") {
                    PartSlider(name: "Red", part: $color.red, tint: .red)
                    PartSlider(name: "Green", part: $color.green, tint: .green)
                    PartSlider(name: "Blue", part: $color.blue, tint: .blue)
                    PartSlider(name: "Alpha", part: $color.alpha, tint: .gray)
                }
            }
            .navigationTitle("RGB and Hex")
            .navigationBarTitleDisplayMode(.inline)
            .onChange(of: hex) {
                if let new = RGBColor(hex: hex) { color = new }
            }
            .onChange(of: color) {
                // Leave the text alone while it already means this color, such as #FD0.
                if RGBColor(hex: hex) != color { hex = color.hex }
            }
        }
    }
}

private struct PartSlider: View {
    let name: String
    @Binding var part: UInt8
    let tint: Color

    var body: some View {
        HStack {
            Text(name).frame(width: 60, alignment: .leading)
            Slider(value: Binding { Double(part) } set: { part = UInt8($0) }, in: 0...255, step: 1)
                .tint(tint)
                .accessibilityLabel(name)
            Text("\(part)")
                .monospacedDigit()
                .frame(width: 40, alignment: .trailing)
                .accessibilityIdentifier(name + " value")
        }
    }
}

extension Color {
    init(_ color: RGBColor) {
        self.init(
            .sRGB,
            red: Double(color.red) / 255,
            green: Double(color.green) / 255,
            blue: Double(color.blue) / 255,
            opacity: Double(color.alpha) / 255
        )
    }
}

#Preview {
    ConverterView()
}
