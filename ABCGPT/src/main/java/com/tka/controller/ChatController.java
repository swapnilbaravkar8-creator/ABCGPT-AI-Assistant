
package com.tka.controller;

import com.tka.dto.ChatRequest;
import com.tka.dto.ChatResponse;
import com.tka.service.AIService;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api")
public class ChatController {

	private final AIService aiService;

	public ChatController(AIService aiService) {
		this.aiService = aiService;
	}

	@PostMapping("/chat")
	public ResponseEntity<ChatResponse> chat(@RequestBody ChatRequest request) {

		if (request.getMessage() == null || request.getMessage().isBlank()) {

			return ResponseEntity.badRequest().build();
		}

		String answer = aiService.getResponse(request.getMessage());

		return ResponseEntity.ok(new ChatResponse(answer));
	}
}
