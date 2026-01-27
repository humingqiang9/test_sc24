// Структура для хранения информации о точке на языке Zig
pub const Point = struct {
    x: f64,
    y: f64,
    name: []const u8,

    // Конструктор точки
    pub fn init(x_val: f64, y_val: f64, name_val: []const u8) Point {
        return Point{
            .x = x_val,
            .y = y_val,
            .name = name_val,
        };
    }

    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Точка: {s} (x={d}, y={d})\n", .{ self.name, self.x, self.y });
    }
};

// Пример использования
pub fn main() !void {
    const point = Point.init(10.5, 20.3, "A");
    point.print();
}
