package com.snapcart.controller;

import com.snapcart.dto.ChatRequest;
import com.snapcart.dto.ChatResponse;
import com.snapcart.service.AIService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/ai")
@CrossOrigin(origins = "http://localhost:4200")
public class AIController {

    @Autowired
    private AIService aiService;

    @PostMapping("/chat")
    public ResponseEntity<ChatResponse> chat(@RequestBody ChatRequest request) {
        try {
            ChatResponse response = aiService.processChat(request);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            e.printStackTrace();
            ChatResponse errorResponse = new ChatResponse();
            errorResponse.setAiMessage("Sorry, I encountered an error. Please try again.");
            return ResponseEntity.ok(errorResponse);
        }
    }
}
