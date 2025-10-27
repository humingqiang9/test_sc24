const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        std.debug.print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

// Функция для создания случайного имени файла
fn generateRandomFileName() [20]u8 {
    var random_bytes: [12]u8 = undefined;
    std.crypto.random.bytes(&random_bytes);
    
    var result: [20]u8 = undefined;
    const prefix = "point_";
    @memcpy(result[0..prefix.len], prefix);
    
    for (0..12) |i| {
        const byte = random_bytes[i];
        const c = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"[byte % 62];
        result[prefix.len + i] = c;
    }
    
    @memcpy(result[prefix.len + 12 .. prefix.len + 16], ".txt");
    return result;
}

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{
        .x = 3.14,
        .y = 2.71,
    };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    const random_name = generateRandomFileName();
    const file_name = random_name[0..16];
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writer().print("Point(x: {}, y: {})\n", .{ point.x, point.y });
    
    std.debug.print("Point data saved to file: {s}\n", .{file_name});
}