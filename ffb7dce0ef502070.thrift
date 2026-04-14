namespace java com.example.orders
namespace py orders_service

struct Order {
  1: string id,
  2: string customer_name,
  3: list<string> items,
  4: double total_amount,
  5: string status
}

exception OrderNotFoundException {
  1: string message
}

service OrderService {
  Order createOrder(1: Order order),
  Order getOrder(1: string order_id) throws (1: OrderNotFoundException not_found),
  list<Order> listOrders(),
  bool cancelOrder(1: string order_id),
  Order updateOrderStatus(1: string order_id, 2: string status) throws (1: OrderNotFoundException not_found)
}
