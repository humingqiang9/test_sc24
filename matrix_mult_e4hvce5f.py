import numpy as np

def main():
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)
    matrix_b = np.random.rand(4, 2)
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of matrix multiplication (A * B):")
    print(result)
    print(f"\nResult shape: {result.shape}")
    
    # Also demonstrate with predefined matrices
    print("\n" + "="*50)
    print("Using predefined matrices:")
    
    matrix_c = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_d = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix C (2x3):")
    print(matrix_c)
    print("\nMatrix D (3x2):")
    print(matrix_d)
    
    result2 = np.dot(matrix_c, matrix_d)
    print("\nResult of matrix multiplication (C * D):")
    print(result2)
    print(f"\nResult shape: {result2.shape}")

if __name__ == "__main__":
    main()