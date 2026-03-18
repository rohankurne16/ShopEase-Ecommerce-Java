package com.TreckTrack.bin;

public class Product_images {

    private int id;           // Matches table column 'id'
    private int productId;    // Matches table column 'product_id'
    private String imageUrl;  // Matches table column 'image_url'

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }
}
