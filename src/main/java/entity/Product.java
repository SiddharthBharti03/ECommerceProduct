package entity;

import common.BaseClass;
import jakarta.persistence.*;

@Entity
@Table(name = "product_name")
public class Product extends BaseClass {
    @Column(name="product_name",nullable = false,length = 50)
    private String productName;
    @Column(name="product_description",nullable = false,length = 200)
    private String productDescription;
    @Column(name="product_price",nullable = false,length = 50)
    private Double productPrice;
    @Column(name="product_availability",nullable = false,length = 50)
    private Boolean availability;
    @Column(name="product_rating",nullable = false,length = 50)
    private Double productRating;
    @Column(name = "vendor_id", nullable = false)
    private int vendorId;
    @Column(name="category")
    private String category;
    @Column(name="product_image", length=200)
    private String productImage;
    @Column(name="product_stock", nullable=false)
    private Integer stock;

    // Getter and Setter
    public Integer getStock() {
        return stock;
    }

    public void setStock(Integer stock) {
        this.stock = stock;
    }

    public String getProductImage() {
        return productImage;
    }

    public void setProductImage(String productImage) {
        this.productImage = productImage;
    }

    public Product() {
    }

    public Product(String productName, String productDescription, Double productPrice, Boolean availability, Double productRating, Integer stock) {
        this.productName = productName;
        this.productDescription = productDescription;
        this.productPrice = productPrice;
        this.availability = availability;
        this.productRating = productRating;
        this.stock = stock;
    }

    public int getVendorId() {
        return vendorId;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public void setVendorId(int vendorId) {
        this.vendorId = vendorId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getProductDescription() {
        return productDescription;
    }

    public void setProductDescription(String productDescription) {
        this.productDescription = productDescription;
    }

    public Double getProductPrice() {
        return productPrice;
    }

    public void setProductPrice(Double productPrice) {
        this.productPrice = productPrice;
    }

    public Boolean getAvailability() {
        return availability;
    }

    public void setAvailability(Boolean availability) {
        this.availability = availability;
    }

    public Double getProductRating() {
        return productRating;
    }

    public void setProductRating(Double productRating) {
        this.productRating = productRating;
    }

    @Override
    public String toString() {
        return "Product{" +
                "productName='" + productName + '\'' +
                ", productDescription='" + productDescription + '\'' +
                ", productPrice=" + productPrice +
                ", availability=" + availability +
                ", productRating=" + productRating +
                '}';
    }
}
