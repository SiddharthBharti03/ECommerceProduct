package service;

import entity.Order;
import jakarta.persistence.EntityManager;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;
import java.util.List;

public class OrderServiceImpl implements OrderService {

    @Override
    public List<Order> getOrdersByUser(int userId) {
        EntityManager em= Persistence.createEntityManagerFactory("myDB").createEntityManager();
        String jpql = "SELECT o FROM Order o WHERE o.userId = :uid ORDER BY o.orderDate DESC";
        TypedQuery<Order> query = em.createQuery(jpql, Order.class);
        query.setParameter("uid", userId);
        return query.getResultList();

    }

    @Override
    public void placeOrder(Order order) {
        EntityManager em= Persistence.createEntityManagerFactory("myDB").createEntityManager();
        em.getTransaction().begin();
        em.persist(order);
        em.getTransaction().commit();
        em.close();
    }
}