# 创建一个Julia程序来演示矩阵创建和转置操作

println("Julia Matrix Creation and Transpose Example")

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Original Matrix:")
println(matrix)

# 对矩阵进行转置操作
transposed_matrix = transpose(matrix)
println("Transposed Matrix:")
println(transposed_matrix)

# 创建一个随机矩阵示例
println("\nRandom 4x3 Matrix:")
random_matrix = rand(4, 3)
println(random_matrix)

println("\nTransposed Random Matrix:")
random_transposed = random_matrix'
println(random_transposed)

# 使用不同数据类型的矩阵
println("\nFloat Matrix:")
float_matrix = [1.5 2.7 3.9; 4.2 5.1 6.8]
println(float_matrix)

println("\nTransposed Float Matrix:")
float_transposed = float_matrix'
println(float_transposed)

# 创建字符串矩阵示例
println("\nString Matrix:")
string_matrix = ["Hello" "World" "Julia"; "Matrix" "Transpose" "Example"]
println(string_matrix)

println("\nTransposed String Matrix:")
string_transposed = string_matrix'
println(string_transposed)