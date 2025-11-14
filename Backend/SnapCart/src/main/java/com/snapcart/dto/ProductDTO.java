package com.snapcart.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProductDTO {
    private Long id;
    private String name;
    private String gender;
    private String color;
    private BigDecimal price;
    private String category;
    private String description;
    private String style;
    private List<String> imageUrls;
    private List<String> sizes;
    private List<String> occasions;
}
