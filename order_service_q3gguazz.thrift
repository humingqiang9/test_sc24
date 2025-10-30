namespace java com.example.orderservice
namespace php order_service
namespace py order_service

// Enum for order status
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  PROCESSING = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Struct for representing an order item
struct OrderItem {
  1: required i64 productId,
  2: required string productName,
  3: required i32 quantity,
  4: required double price
}

// Struct for representing an order
struct Order {
  1: required i64 orderId,
  2: required string customerId,
  3: required list<OrderItem> items,
  4: required double totalAmount,
  5: required OrderStatus status,
  6: required string createdAt,
  7: optional string updatedAt
}

// Exception for order-related errors
exception OrderException {
  1: string message,
  2: i32 errorCode
}

// Main service definition
service OrderService {
  // Create a new order
  Order createOrder(1: Order order) throws (1: OrderException ex),
  
  // Get an order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Update order status
  bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
  
  // Cancel an order
  bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Get all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerId) throws (1: OrderException ex),
  
  // Get all orders with a specific status
  list<Order> getOrdersByStatus(1: OrderStatus status) throws (1: OrderException ex)
}