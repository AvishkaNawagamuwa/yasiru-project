package com.snapcart.controller;

import com.snapcart.dto.ImageIdentifyRequest;
import com.snapcart.dto.ImageIdentifyResponse;
import com.snapcart.service.ImageIdentifyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/image")
public class ImageController {

    @Autowired
    private ImageIdentifyService imageIdentifyService;

    @PostMapping("/identify")
    public ResponseEntity<ImageIdentifyResponse> identifyImage(@RequestBody ImageIdentifyRequest request) {
        ImageIdentifyResponse response = imageIdentifyService.identifyImage(request);
        return ResponseEntity.ok(response);
    }
}
