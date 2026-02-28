package service;

import entity.Product;
import entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;

import java.util.List;

public class UserServiceImpl implements UserService{
    EntityManager em= Persistence.createEntityManagerFactory("myDB").createEntityManager();
    public void saveUser(User user){
        EntityTransaction t=em.getTransaction();
        t.begin();
        em.persist(user);
        t.commit();
        em.close();
    }

    @Override
    public User userLogin(String email, String password) {

        List<User> list = em.createQuery(
                        "SELECT u FROM User u WHERE u.email = :email AND u.password = :password",
                        User.class
                )
                .setParameter("email", email)
                .setParameter("password", password)
                .getResultList();

        if(list.isEmpty()){
            return null;
        }

        return list.get(0);
    }

    @Override
    public int getTotalUsers() {

        Long count = em.createQuery(
                "SELECT COUNT(u) FROM User u",
                Long.class
        ).getSingleResult();

        em.close();

        return count.intValue();
    }

    @Override
    public void deleteUser(int userId) {
        em.getTransaction().begin();
        User user = em.find(User.class, userId);
        if (user != null) {
            em.remove(user);
        }
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public List<User> getAllUsers() {
        TypedQuery<User> query = em.createQuery("SELECT u FROM User u", User.class);
        List<User> users = query.getResultList();
        return users;
    }

    @Override
    public void updateUser(User user) {
        em.getTransaction().begin();
        em.merge(user);
        em.getTransaction().commit();
    }

}
