// Swift enum with associated values
enum Color {
    case red
    case green
    case blue
    case custom(Int, Int, Int) // RGB values
    case named(String, Int) // Name and brightness
}

// Example usage
let myColor = Color.custom(255, 128, 0)
let namedColor = Color.named("Sunset", 80)

// Switch statement to handle the enum
switch myColor {
case .red:
    print("Red color")
case .green:
    print("Green color")
case .blue:
    print("Blue color")
case .custom(let r, let g, let b):
    print("Custom color with RGB: \(r), \(g), \(b)")
case .named(let name, let brightness):
    print("Named color \(name) with brightness \(brightness)")
}