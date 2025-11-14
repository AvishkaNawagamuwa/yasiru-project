package com.snapcart.service;

import com.snapcart.dto.ChatRequest;
import com.snapcart.dto.ChatResponse;
import com.snapcart.dto.GeminiSearchParams;
import com.snapcart.dto.ProductDTO;
import com.snapcart.entity.Product;
import com.snapcart.entity.ProductImage;
import com.snapcart.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class AIService {

    @Autowired
    private GeminiService geminiService;

    @Autowired
    private ProductRepository productRepository;

    public ChatResponse processChat(ChatRequest request) {
        GeminiSearchParams searchParams = geminiService.analyzeUserMessage(request.getMessage());

        ChatResponse response = new ChatResponse();

        // Check if we should search for products or just respond
        List<ProductDTO> productDTOs = new ArrayList<>();
        if (searchParams.getShouldSearch() != null && searchParams.getShouldSearch()) {
            List<Product> products = searchProducts(searchParams);
            productDTOs = products.stream()
                    .limit(20) // Limit to 20 products for better UX
                    .map(this::convertToDTO)
                    .collect(Collectors.toList());

            // Enhance AI message with product count
            String aiMessage = searchParams.getAiResponse();
            if (productDTOs.size() > 0) {
                aiMessage += String.format(" I found %d perfect options for you!", productDTOs.size());
            } else {
                aiMessage = "Hmm, I couldn't find exact matches for that. Could you try different preferences? Maybe a different color or style?";
            }
            response.setAiMessage(aiMessage);
        } else {
            // Just conversational response, no product search
            response.setAiMessage(searchParams.getAiResponse() != null
                    ? searchParams.getAiResponse()
                    : "I'd love to help you find something! What are you looking for?");
        }

        response.setProducts(productDTOs);
        response.setFollowUpQuestions(searchParams.getMissingInfo());

        return response;
    }

    private List<Product> searchProducts(GeminiSearchParams params) {
        String gender = params.getGender();
        String color = params.getColor();
        String category = params.getCategory();
        String occasion = params.getOccasion();
        String style = params.getStyle();
        BigDecimal maxBudget = null;

        if (params.getBudget() != null && !params.getBudget().isEmpty()) {
            try {
                maxBudget = new BigDecimal(params.getBudget());
            } catch (NumberFormatException e) {
                maxBudget = null;
            }
        }

        return productRepository.searchProducts(gender, color, category, occasion, style, maxBudget);
    }

    private ProductDTO convertToDTO(Product product) {
        ProductDTO dto = new ProductDTO();
        dto.setId(product.getId());
        dto.setName(product.getName());
        dto.setGender(product.getGender());
        dto.setColor(product.getColor());
        dto.setPrice(product.getPrice());
        dto.setCategory(product.getCategory().getName());
        dto.setDescription(product.getDescription());
        dto.setStyle(product.getStyle());

        dto.setImageUrls(product.getImages().stream()
                .map(ProductImage::getImageUrl)
                .collect(Collectors.toList()));

        dto.setSizes(product.getSizes().stream()
                .map(ps -> ps.getSize().getSizeName())
                .collect(Collectors.toList()));

        dto.setOccasions(product.getOccasions().stream()
                .map(po -> po.getOccasion().getName())
                .collect(Collectors.toList()));

        return dto;
    }
}
