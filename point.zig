// Определение структуры точки
const Point = struct {
    x: f32,
    y: f32,
};

// Функция для создания новой точки
fn createPoint(x: f32, y: f32) Point {
    return Point{ .x = x, .y = y };
}

// Основная функция
pub fn main() !void {
    // Создаем точку
    var point = createPoint(3.5, 7.2);
    
    // Выводим информацию о точке
    std.debug.print("Point: x={d}, y={d}\n", .{ point.x, point.y });
    
    // Сохраняем точку в файл со случайным именем
    const random_name = try generateRandomFileName();
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point coordinates:\n");
    try file.writer().print("x: {d}\n", .{point.x});
    try file.writer().print("y: {d}\n", .{point.y});
    
    std.debug.print("Point data saved to file: {s}\n", .{random_name});
}

// Функция для генерации случайного имени файла
fn generateRandomFileName() ![]u8 {
    var buffer: [16]u8 = undefined;
    var result: [32]u8 = undefined;
    
    // Используем текущее время для генерации случайного имени
    const seed = @as(u64, @intFromPtr(&buffer));
    var prng = std.rand.DefaultPrng.init(seed);
    const random = prng.random();
    
    // Генерируем случайное имя
    _ = try std.fmt.bufPrint(&result, "point_{}.txt", .{random.int(u32)});
    
    // Возвращаем копию строки
    return std.cstr.add0(allocator, result[0..std.mem.len(&result)]) orelse return error.OutOfMemory;
}

// Используем стандартную библиотеку
const std = @import("std");
const allocator = std.testing.allocator;