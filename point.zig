const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Определяем структуру точки
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для отображения точки
    pub fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Отображаем точку
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    // Создаем буфер для случайного имени файла
    var file_name_buffer: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    for (0..file_name_buffer.len) |i| {
        file_name_buffer[i] = charset[rand.uintLessThan(usize, charset.len)];
    }
    
    // Добавляем расширение .dat
    var file_name = try std.fmt.allocPrint(std.heap.page_allocator, "{s}.dat", .{file_name_buffer[0..]});
    defer std.heap.page_allocator.free(file_name);
    
    print("Saving point to file: {s}\n", .{file_name});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем точку в файл
    try std.json.stringify(point, .{}, file.writer());
    
    print("Point saved successfully to {s}\n", .{file_name});
}