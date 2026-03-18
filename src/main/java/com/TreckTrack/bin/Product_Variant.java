package com.TreckTrack.bin;

import java.util.List;

public class Product_Variant {

    private int variantId;
    private int stock;
    private String color;
    private String size;
    private double price;

    // 🔥 IMPORTANT: images for this variant
    private List<Product_images> images;

    // -------- Getters & Setters --------

    public int getVariantId() {
        return variantId;
    }

    public void setVariantId(int variantId) {
        this.variantId = variantId;
    }

    public int getStock() {
        return stock;
    }

    public void setStock(int stock) {
        this.stock = stock;
    }

    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public String getSize() {
        return size;
    }

    public void setSize(String size) {
        this.size = size;
    }

    // 🔥 Images getter & setter
    public List<Product_images> getImages() {
        return images;
    }

    public void setImages(List<Product_images> images) {
        this.images = images;
    }

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}
    
    
}
