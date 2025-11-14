package com.snapcart.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ChatResponse {
    private String aiMessage;
    private List<ProductDTO> products;
    private List<String> followUpQuestions;
}
