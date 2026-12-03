// Builds riceset.terminal: a Terminal.app profile with the Ghostty colors on a #2b2a26 background.
import AppKit
// Colors are stored as sRGB, which matches what a color picker reads on screen.
// Don't change them with AppleScript: it saves generic RGB, which renders lighter.
func color(_ hex: String) -> Data {
  let v = UInt32(hex.dropFirst(), radix: 16)!
  let c = NSColor(srgbRed: CGFloat((v >> 16) & 0xff) / 255, green: CGFloat((v >> 8) & 0xff) / 255,
                  blue: CGFloat(v & 0xff) / 255, alpha: 1)
  return try! NSKeyedArchiver.archivedData(withRootObject: c, requiringSecureCoding: false)
}
guard let font = NSFont(name: "MapleMono-NF-Regular", size: 13) else { fatalError("Maple Mono NF not found") }
let ansi = ["Black": "#06080a", "Red": "#ee6d85", "Green": "#95c561", "Yellow": "#d7a65f",
            "Blue": "#7199ee", "Magenta": "#a485dd", "Cyan": "#38a89d", "White": "#a0a8cd"]
let bright = ["Black": "#212234", "Red": "#ee6d85", "Green": "#95c561", "Yellow": "#d7a65f",
              "Blue": "#7199ee", "Magenta": "#a485dd", "Cyan": "#38a89d", "White": "#a0a8cd"]
var p: [String: Any] = [
  "name": "riceset", "type": "Window Settings", "ProfileCurrentVersion": 2.07,
  "BackgroundColor": color("#2b2a26"), "TextColor": color("#a0a8cd"), "TextBoldColor": color("#a0a8cd"),
  "CursorColor": color("#a0a8cd"), "SelectionColor": color("#3a3d55"),
  "Font": try! NSKeyedArchiver.archivedData(withRootObject: font, requiringSecureCoding: false),
  "FontAntialias": true, "UseBoldFonts": true, "UseBrightBold": false,
  "columnCount": 120, "rowCount": 30, "CursorType": 0, "CursorBlink": false,
  // Title: only the shell's title ("riceset@MacBook", set in prompt.zsh)
  "WindowTitle": "riceset@MacBook",
  "ShowRepresentedURLInTitle": false, "ShowRepresentedURLPathInTitle": false,
  "ShowActiveProcessInTitle": false, "ShowActiveProcessArgumentsInTitle": false,
  "ShowShellCommandInTitle": false, "ShowDimensionsInTitle": false, "ShowTTYNameInTitle": false,
  "ShowWindowSettingsNameInTitle": false, "ShowCommandKeyInTitle": false, "ShowComponentsWhenTabHasCustomTitle": false,
  "shellExitAction": 1,
]
for (k, v) in ansi { p["ANSI\(k)Color"] = color(v) }
for (k, v) in bright { p["ANSIBright\(k)Color"] = color(v) }
let data = try! PropertyListSerialization.data(fromPropertyList: p, format: .xml, options: 0)
try! data.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
print("wrote \(CommandLine.arguments[1]) (\(data.count) bytes)")
