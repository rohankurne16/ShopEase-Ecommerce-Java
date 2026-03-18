package com.TreckTrack.bin;

import java.util.List;

public class Product {

    private int id;
    private String name;
    private String category;
    private double price;          // base price
    private String description;
    private String image;
    private int quantity;
    
    // for cart only

    private List<Product_Variant> variants;
    
    
    private String color;
    private String size;

    public String getColor() { return color; }
    public void setColor(String color) { this.color = color; }

    public String getSize() { return size; }
    public void setSize(String size) { this.size = size; }

    
    
 // In Product.java
    private Product_Variant selectedVariant;

    public Product_Variant getSelectedVariant() {
        return selectedVariant;
    }

    public void setSelectedVariant(Product_Variant selectedVariant) {
        this.selectedVariant = selectedVariant;
    }


    // -------- Cart Logic --------
    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getTotalPrice() {
        return price * quantity;
    }

    // -------- Getters & Setters --------
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public List<Product_Variant> getVariants() {
        return variants;
    }

    public void setVariants(List<Product_Variant> variants) {
        this.variants = variants;
    }
}
