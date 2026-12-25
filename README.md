# RGB to Hex Color Converter

[![CI](https://github.com/halilozel1903/RGBtoHexColorConverter/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/RGBtoHexColorConverter/actions/workflows/ci.yml)

![Colorful cubes](colors.jpg)

Converts colors from RGB to hex and from hex to RGB while you type or move a slider, and shows the color. Written in SwiftUI.

| RGB and hex |
| :---: |
| <img src="docs/screenshots/converter.png" width="220" alt="RGB and hex"> |

## How the conversion works

A color on a screen is a mix of red, green and blue, each from 0 to 255. A hex code writes the same three numbers with two digits each in base 16, where the digits go from 0 to F.

| Color | RGB | Hex |
| --- | --- | --- |
| Red | 255, 0, 0 | `#FF0000` |
| Gold | 255, 215, 0 | `#FFD700` |
| Teal | 0, 128, 128 | `#008080` |

For gold, 255 is `FF` because 15 × 16 + 15 = 255, and 215 is `D7` because 13 × 16 + 7 = 215.

The app also reads the short form, where `#FD0` means `#FFDD00`, and codes with alpha at the end, such as `#FFD70080`.

## Code

- [`RGBColor.swift`](RGBHexColorCoder/RGBColor.swift) reads and writes hex codes. It has no UI code, so you can copy it into your project.
- [`ConverterView.swift`](RGBHexColorCoder/ConverterView.swift) is the screen.

## Build

Open `RGBHexColorCoder.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.
