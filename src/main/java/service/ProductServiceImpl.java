package service;

import entity.Product;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;

import java.util.List;

public class ProductServiceImpl implements ProductService{
    EntityManager em= Persistence.createEntityManagerFactory("myDB").createEntityManager();
    @Override
    public void addProduct(Product product) {
        EntityTransaction t=em.getTransaction();
        t.begin();
        em.persist(product);
        t.commit();
        em.close();
    }

    @Override
    public List<Product> fetchAllProducts() {
        List<Product> products = em.createQuery("SELECT p FROM Product p", Product.class)
                .getResultList();
        return products;
    }

    @Override
    public Product fetchProductById(int id) {
        Product product = em.find(Product.class, id);
        return product;
    }

    @Override
    public Product updateProductById(int id,Product updatedProduct) {

        Product existingProduct = em.find(Product.class, id);

        if (existingProduct != null) {
            existingProduct.setProductName(updatedProduct.getProductName());
            existingProduct.setProductDescription(updatedProduct.getProductDescription());
            existingProduct.setProductPrice(updatedProduct.getProductPrice());
            existingProduct.setAvailability(updatedProduct.getAvailability());
            existingProduct.setProductRating(updatedProduct.getProductRating());

            return em.merge(existingProduct);
        }

        return null;
    }

    @Override
    public void deleteProductById(int id) {
        EntityTransaction tx = null;
        try {
            tx = em.getTransaction();
            tx.begin();

            Product product = em.find(Product.class, id);
            if (product != null) {
                em.remove(product);
            }

            tx.commit();
        } catch (Exception e) {
            if (tx != null && tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Product> fetchProductsByVendorId(int vendorId) {
        try {
            String jpql = "SELECT p FROM Product p WHERE p.vendorId = :vid";

            TypedQuery<Product> query = em.createQuery(jpql, Product.class);
            query.setParameter("vid", vendorId);

            List<Product> list = query.getResultList();

            System.out.println("Products size: " + list.size());

            return list;

        } finally {
            em.close();
        }
    }

    @Override
    public List<Product> fetchProductsByCategory(String type) {
        String jpql = "SELECT p FROM Product p WHERE LOWER(p.category) = :category";
        TypedQuery<Product> query = em.createQuery(jpql, Product.class);
        query.setParameter("category", type.toLowerCase());
        return query.getResultList();

    }

    @Override
    public Product getProductById(int productId) {
        Product product = null;
        try {
            product = em.find(Product.class, productId);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return product;
    }

    @Override
    public void decreaseStock(int productId, int quantity) {
        Product product = em.find(Product.class, productId);
        if (product != null) {
            int currentStock = product.getStock() != null ? product.getStock() : 0;
            product.setStock(Math.max(currentStock - quantity, 0));

            // Persist the change
            em.getTransaction().begin();  // start transaction
            em.merge(product);           // merge changes
            em.getTransaction().commit(); // commit transaction
        }
    }
}
