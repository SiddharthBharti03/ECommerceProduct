package service;

import entity.Product;
import entity.User;
import entity.Vendor;
import enums.Status;
import jakarta.persistence.*;

import java.util.List;

public class VendorServiceImpl implements VendorService {

    private EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("myDB");

    @Override
    public void saveVendor(Vendor vendor) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction t = em.getTransaction();

        t.begin();
        em.persist(vendor);
        t.commit();

        em.close();
    }

    @Override
    public Vendor vendorLogin(String email, String password) {
        EntityManager em = emf.createEntityManager();

        try {
            TypedQuery<Vendor> query = em.createQuery(
                    "SELECT v FROM Vendor v WHERE v.email = :email AND v.password = :password",
                    Vendor.class
            );

            query.setParameter("email", email);
            query.setParameter("password", password);

            return query.getSingleResult();

        } catch (Exception e) {
            return null;
        } finally {
            em.close();
        }
    }

    @Override
    public List<Vendor> getPendingVendors() {
        EntityManager em = emf.createEntityManager();

        try {
            String jpql = "SELECT v FROM Vendor v WHERE v.status = :status";
            return em.createQuery(jpql, Vendor.class)
                    .setParameter("status", Status.PENDING)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public void updateVendorStatus(int id, Status status) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            Vendor vendor = em.find(Vendor.class, id);
            if (vendor != null) {
                vendor.setStatus(status);
                em.merge(vendor);
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }
    @Override
    public Vendor findByEmail(String email) {
        try {
            EntityManager em = emf.createEntityManager();
            return em.createQuery(
                            "SELECT v FROM Vendor v WHERE v.email = :email",
                            Vendor.class)
                    .setParameter("email", email)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }

    @Override
    public int getTotalVendors() {
        EntityManager em = emf.createEntityManager();

        Long count = em.createQuery(
                "SELECT COUNT(v) FROM Vendor v",
                Long.class
        ).getSingleResult();

        em.close();
        return count.intValue();
    }

    @Override
    public int getPendingVendorCount() {
        EntityManager em = emf.createEntityManager();

        Long count = em.createQuery(
                        "SELECT COUNT(v) FROM Vendor v WHERE v.status = :status",
                        Long.class
                ).setParameter("status", Status.PENDING)
                .getSingleResult();

        em.close();
        return count.intValue();
    }

    @Override
    public int getApprovedVendorCount() {
        EntityManager em = emf.createEntityManager();

        Long count = em.createQuery(
                        "SELECT COUNT(v) FROM Vendor v WHERE v.status = :status",
                        Long.class
                ).setParameter("status", Status.ACTIVE)
                .getSingleResult();

        em.close();
        return count.intValue();
    }

    @Override
    public List<Vendor> getRecentVendors() {
        EntityManager em = emf.createEntityManager();

        List<Vendor> list = em.createQuery(
                        "SELECT v FROM Vendor v ORDER BY v.id DESC",
                        Vendor.class
                ).setMaxResults(5)
                .getResultList();

        em.close();
        return list;
    }

    @Override
    public void approveVendor(int id) {
        updateVendorStatus(id, Status.ACTIVE);
    }

    @Override
    public void rejectVendor(int id) {
        updateVendorStatus(id, Status.BLOCKED);
    }

    @Override
    public List<Vendor> getAllVendors() {
        EntityManager em = emf.createEntityManager();
        TypedQuery<Vendor> query = em.createQuery("SELECT v FROM Vendor v", Vendor.class);
        List<Vendor> vendors = query.getResultList();
        return vendors;
    }

    @Override
    public void deleteVendor(int id) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        Vendor vendor = em.find(Vendor.class, id);
        if (vendor != null) {
            em.remove(vendor);
        }
        em.getTransaction().commit();
        em.close();
    }


}


