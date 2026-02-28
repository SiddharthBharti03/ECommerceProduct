package service;

import entity.Order;
import java.util.List;

public interface OrderService {
    List<Order> getOrdersByUser(int userId);
    void placeOrder(Order order);
}