package service;

import entity.Product;

import java.util.List;

public interface ProductService {
    void addProduct(Product product);
    List<Product> fetchAllProducts();
    Product fetchProductById(int id);
    Product updateProductById(int id,Product updatedProduct);
    void deleteProductById(int id);
    List<Product> fetchProductsByVendorId(int vendorId);

    List<Product> fetchProductsByCategory(String type);

    Product getProductById(int productId);
    void decreaseStock(int productId, int quantity);
}
