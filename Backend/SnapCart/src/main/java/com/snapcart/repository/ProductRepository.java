package com.snapcart.repository;

import com.snapcart.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.List;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {

    @Query("SELECT DISTINCT p FROM Product p " +
            "LEFT JOIN p.occasions po " +
            "LEFT JOIN po.occasion o " +
            "WHERE (:gender IS NULL OR LOWER(p.gender) = LOWER(:gender)) " +
            "AND (:color IS NULL OR LOWER(p.color) LIKE LOWER(CONCAT('%', :color, '%'))) " +
            "AND (:category IS NULL OR LOWER(p.category.name) = LOWER(:category)) " +
            "AND (:occasion IS NULL OR LOWER(o.name) = LOWER(:occasion)) " +
            "AND (:style IS NULL OR LOWER(p.style) LIKE LOWER(CONCAT('%', :style, '%'))) " +
            "AND (:maxBudget IS NULL OR p.price <= :maxBudget)")
    List<Product> searchProducts(
            @Param("gender") String gender,
            @Param("color") String color,
            @Param("category") String category,
            @Param("occasion") String occasion,
            @Param("style") String style,
            @Param("maxBudget") BigDecimal maxBudget);

    List<Product> findByGender(String gender);

    List<Product> findByColor(String color);

    List<Product> findByPriceLessThanEqual(BigDecimal price);
}
